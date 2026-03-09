/*
 * FPGA TCP Accelerator - Server Logic
 * Function: Receives Integers, Adds Constant via FPGA, Returns Result.
 */

#include <stdio.h>
#include <string.h>
#include "lwip/err.h"
#include "lwip/tcp.h"
#include "xaxidma.h"
#include "xparameters.h"
#include "xil_cache.h"
#include "xil_printf.h"

/* CONFIGURATION */
#define SERVER_PORT      7
#define ADD_CONSTANT     5       // The number the FPGA will add
#define MAX_PACKET_SIZE  65535

/* DMA INSTANCES */
XAxiDma Dma0; // For Input A (Ethernet Data) and Output (Result)
XAxiDma Dma1; // For Input B (The Constant '5')

/*  MEMORY BUFFERS  */
/* 'aligned(64)' is mandatory for DMA Cache Safety */
int RxBuffer_Result[MAX_PACKET_SIZE / 4] __attribute__ ((aligned(64)));
int TxBuffer_ListB[MAX_PACKET_SIZE / 4]  __attribute__ ((aligned(64)));



/* * 1. Initialize DMA Hardware
 * Pre-fills the "List B" buffer with the constant number (5) */
int init_dma_system() {
    XAxiDma_Config *Cfg0, *Cfg1;
    int Status;

    xil_printf("Initializing DMA Hardware...\r\n");

    /* Initialize DMA 0 */
    Cfg0 = XAxiDma_LookupConfig(XPAR_AXIDMA_0_DEVICE_ID);
    if (!Cfg0) { xil_printf("DMA 0 Config not found\r\n"); return XST_FAILURE; }

    Status = XAxiDma_CfgInitialize(&Dma0, Cfg0);
    if (Status != XST_SUCCESS) return XST_FAILURE;

    /* Initialize DMA 1 */
    Cfg1 = XAxiDma_LookupConfig(XPAR_AXIDMA_1_DEVICE_ID);
    if (!Cfg1) { xil_printf("DMA 1 Config not found\r\n"); return XST_FAILURE; }

    Status = XAxiDma_CfgInitialize(&Dma1, Cfg1);
    if (Status != XST_SUCCESS) return XST_FAILURE;

    /* Disable Interrupts (Using Polling Mode for simplicity) */
    XAxiDma_IntrDisable(&Dma0, XAXIDMA_IRQ_ALL_MASK, XAXIDMA_DEVICE_TO_DMA);
    XAxiDma_IntrDisable(&Dma0, XAXIDMA_IRQ_ALL_MASK, XAXIDMA_DMA_TO_DEVICE);
    XAxiDma_IntrDisable(&Dma1, XAXIDMA_IRQ_ALL_MASK, XAXIDMA_DMA_TO_DEVICE);

    /* Pre-fill Buffer B with our Constant */
    for(int i = 0; i < (MAX_PACKET_SIZE / 4); i++) {
        TxBuffer_ListB[i] = ADD_CONSTANT;
    }

    /* Flush Buffer B to RAM so FPGA sees it */
    Xil_DCacheFlushRange((UINTPTR)TxBuffer_ListB, MAX_PACKET_SIZE);

    xil_printf("DMA Init Successful. List B pre-filled with '%d'.\r\n", ADD_CONSTANT);
    return XST_SUCCESS;
}


/* * 2. Receive Callback - The Core Logic
 * This runs automatically when a TCP packet arrives. */
err_t recv_callback(void *arg, struct tcp_pcb *tpcb, struct pbuf *p, err_t err)
{
    /* 1. Safety Check */
    if (!p) {
        tcp_close(tpcb);
        tcp_recv(tpcb, NULL);
        return ERR_OK;
    }

    u32 len = p->len;

    /*  STEP 1: IMMEDIATE ACKNOWLEDGEMENT (The Fix) */

    /* A. Tell LwIP we are ready for more data */
    tcp_recved(tpcb, len);

    /* B. FORCE the ACK packet to be sent to the PC NOW.
     * Do not wait for the function to finish.
     * The PC will see this and start sending Packet 2 immediately.
     */
    tcp_output(tpcb);


    /*  STEP 2: HYBRID INPUT COPY  */
    Xil_DCacheFlushRange((UINTPTR)p->payload, len);
    /* Invalidate Result Buffer */
    Xil_DCacheInvalidateRange((UINTPTR)RxBuffer_Result, MAX_PACKET_SIZE);


    /* STEP 3: TRIGGER FPGA  */

    /* While this runs, the PC is ALREADY sending Packet 2! */
    XAxiDma_SimpleTransfer(&Dma0, (UINTPTR)RxBuffer_Result, len, XAXIDMA_DEVICE_TO_DMA);
    XAxiDma_SimpleTransfer(&Dma1, (UINTPTR)TxBuffer_ListB, len, XAXIDMA_DMA_TO_DEVICE);
    XAxiDma_SimpleTransfer(&Dma0, (UINTPTR)p->payload, len, XAXIDMA_DMA_TO_DEVICE);


    /* STEP 4: BUSY WAIT */
    /* While the CPU waits here, the Ethernet Hardware (GEM)
     * is silently receiving Packet 2 into the background RAM.
     */
    while(XAxiDma_Busy(&Dma0, XAXIDMA_DEVICE_TO_DMA)) {
        /* Wait */
    }


    /*  STEP 5: SEND RESULT  */
    if (tcp_sndbuf(tpcb) > len) {
        err = tcp_write(tpcb, RxBuffer_Result, len, 0);
        tcp_output(tpcb);
    }

    pbuf_free(p);
    return ERR_OK;
}
/* * 3. Connection Accept Callback */
err_t accept_callback(void *arg, struct tcp_pcb *newpcb, err_t err)
{
    static int connection_id = 1;

    /* Hook our receive function to this new connection */
    tcp_recv(newpcb, recv_callback);

    /* Pass the connection ID as an argument (optional usage) */
    tcp_arg(newpcb, (void*)(UINTPTR)connection_id);

    connection_id++;
    return ERR_OK;
}


/* * 4. Start Application */
int start_application()
{
    struct tcp_pcb *pcb;
    err_t err;

    /* Initialize the FPGA DMA first */
    if (init_dma_system() != XST_SUCCESS) {
        xil_printf("CRITICAL ERROR: DMA Init Failed. Stopping.\r\n");
        return -1;
    }

    /* Create TCP Control Block */
    pcb = tcp_new_ip_type(IPADDR_TYPE_ANY);
    if (!pcb) {
        xil_printf("Error: Out of Memory for PCB\r\n");
        return -1;
    }

    /* Bind to Port */
    err = tcp_bind(pcb, IP_ANY_TYPE, SERVER_PORT);
    if (err != ERR_OK) {
        xil_printf("Error: Unable to bind to port %d\r\n", SERVER_PORT);
        return -2;
    }

    /* Start Listening */
    tcp_arg(pcb, NULL);
    pcb = tcp_listen(pcb);
    if (!pcb) {
        xil_printf("Error: tcp_listen failed\r\n");
        return -3;
    }

    /* Set up the Accept Callback */
    tcp_accept(pcb, accept_callback);

    xil_printf("\r\nServer Online @ Port %d\r\n", SERVER_PORT);
    xil_printf("Ready for connections...\r\n");

    return 0;
}
