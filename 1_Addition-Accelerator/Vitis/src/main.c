#include "xaxidma.h"
#include "xparameters.h"
#include "xil_printf.h"
#include "xil_cache.h"
#include "xscugic.h"

//  Address Setup
#define MEM_BASE_ADDR       0x01000000
#define TX_BUFFER_A_BASE    (MEM_BASE_ADDR + 0x00100000)
#define TX_BUFFER_B_BASE    (MEM_BASE_ADDR + 0x00200000)
#define RX_BUFFER_SUM_BASE  (MEM_BASE_ADDR + 0x00300000)

#define DMA0_RX_INTR_ID     XPAR_FABRIC_AXI_DMA_0_S2MM_INTROUT_INTR
#define INTC_DEVICE_ID      XPAR_SCUGIC_SINGLE_DEVICE_ID

#define TRANSFER_LENGTH 128

// Global Instances
XAxiDma Dma0, Dma1;
XScuGic Intc;  // The Interrupt Controller Instance

// Flags
volatile int RxDone = 0;
volatile int Error = 0;

// =================================================================
//  INTERRUPT SERVICE ROUTINE (ISR)
// =================================================================
static void RxIntrHandler(void *Callback)
{
    XAxiDma *AxiDmaInst = (XAxiDma *)Callback;
    u32 IrqStatus;

    // 1. Read pending interrupts
    IrqStatus = XAxiDma_IntrGetIrq(AxiDmaInst, XAXIDMA_DEVICE_TO_DMA);

    // 2. Acknowledge (Clear) the interrupts
    XAxiDma_IntrAckIrq(AxiDmaInst, IrqStatus, XAXIDMA_DEVICE_TO_DMA);

    // 3. Check for errors
    if (!(IrqStatus & XAXIDMA_IRQ_IOC_MASK)) {
        Error = 1;
    }

    // 4. Set the Done Flag
    RxDone = 1;
}

// =================================================================
//  INTERRUPT SETUP HELPER
// =================================================================
int SetupInterruptSystem(XScuGic *IntcInstancePtr, XAxiDma *DmaPtr, u16 IntrId)
{
    int Status;
    XScuGic_Config *IntcConfig;

    // 1. Initialize the GIC
    IntcConfig = XScuGic_LookupConfig(INTC_DEVICE_ID);
    Status = XScuGic_CfgInitialize(IntcInstancePtr, IntcConfig, IntcConfig->CpuBaseAddress);
    if (Status != XST_SUCCESS) return XST_FAILURE;

    // 2. Connect the Interrupt Handler to the GIC
    Status = XScuGic_Connect(IntcInstancePtr, IntrId,
                             (Xil_InterruptHandler)RxIntrHandler,
                             (void *)DmaPtr);
    if (Status != XST_SUCCESS) return XST_FAILURE;

    // 3. Enable the Interrupt Input on the GIC
    XScuGic_Enable(IntcInstancePtr, IntrId);

    // 4. Enable Exception Handling on the Zynq CPU
    Xil_ExceptionInit();
    Xil_ExceptionRegisterHandler(XIL_EXCEPTION_ID_INT,
                                (Xil_ExceptionHandler)XScuGic_InterruptHandler,
                                (void *)IntcInstancePtr);
    Xil_ExceptionEnable();

    return XST_SUCCESS;
}

int main() {
    int Status;
    XAxiDma_Config *Cfg0, *Cfg1;

    int ListA[3] = {100, 200, 50};
    int ListB[3] = {1,   2,   5 };
    int ListSize = 3;

    xil_printf("\r\n Starting Interrupt-Based DMA \r\n");

    // 1. Initialize DMAs
    Cfg0 = XAxiDma_LookupConfig(XPAR_AXIDMA_0_DEVICE_ID);
    XAxiDma_CfgInitialize(&Dma0, Cfg0);

    Cfg1 = XAxiDma_LookupConfig(XPAR_AXIDMA_1_DEVICE_ID);
    XAxiDma_CfgInitialize(&Dma1, Cfg1);

    // 2. SETUP INTERRUPTS
    // We only need to interrupt when the RESULT is ready (Dma0 S2MM)
    Status = SetupInterruptSystem(&Intc, &Dma0, DMA0_RX_INTR_ID);
    if (Status != XST_SUCCESS) {
        xil_printf("Failed to setup interrupts\r\n");
        return XST_FAILURE;
    }

    // 3. ENABLE Interrupts on the DMA Hardware itself
    // Only enabling for Dma0 Receive (S2MM) channel
    XAxiDma_IntrEnable(&Dma0, XAXIDMA_IRQ_ALL_MASK, XAXIDMA_DEVICE_TO_DMA);

    // 4. Map Pointers & Populate Data
    int *PtrA = (int *)TX_BUFFER_A_BASE;
    int *PtrB = (int *)TX_BUFFER_B_BASE;
    int *PtrSum = (int *)RX_BUFFER_SUM_BASE;

    for(int i=0; i < ListSize; i++) {
        PtrA[i] = ListA[i];
        PtrB[i] = ListB[i];
        PtrSum[i] = 0;
    }

    // 5. FLUSH CACHE
    Xil_DCacheFlushRange((UINTPTR)TX_BUFFER_A_BASE, TRANSFER_LENGTH);
    Xil_DCacheFlushRange((UINTPTR)TX_BUFFER_B_BASE, TRANSFER_LENGTH);
    Xil_DCacheFlushRange((UINTPTR)RX_BUFFER_SUM_BASE, TRANSFER_LENGTH);

    xil_printf("Starting Transfers\r\n");

    // 6. START TRANSFERS
    // Reset flag before starting
    RxDone = 0;

    XAxiDma_SimpleTransfer(&Dma0, (UINTPTR)RX_BUFFER_SUM_BASE,
                TRANSFER_LENGTH, XAXIDMA_DEVICE_TO_DMA);
    XAxiDma_SimpleTransfer(&Dma1, (UINTPTR)TX_BUFFER_B_BASE,
                TRANSFER_LENGTH, XAXIDMA_DMA_TO_DEVICE);
    XAxiDma_SimpleTransfer(&Dma0, (UINTPTR)TX_BUFFER_A_BASE,
                TRANSFER_LENGTH, XAXIDMA_DMA_TO_DEVICE);

    // 7. WAIT FOR INTERRUPT
    while (!RxDone && !Error) {
        // You could do other calculations here!
        // For now, we just wait.
    }

    if (Error) {
        xil_printf("DMA Error Occurred!\r\n");
        return XST_FAILURE;
    }

    // 8. VERIFY RESULTS
    Xil_DCacheInvalidateRange((UINTPTR)RX_BUFFER_SUM_BASE, TRANSFER_LENGTH);

    xil_printf(" Results\r\n");
    for(int i=0; i < ListSize; i++) {
        int Calculated = PtrSum[i];
        int Expected = ListA[i] + ListB[i];
        xil_printf("Index %d: %d + %d = %d ", i, ListA[i], ListB[i], Calculated);
        if(Calculated == Expected) xil_printf("(Correct)\r\n");
        else xil_printf("(ERROR)\r\n");
    }

    return 0;
}
