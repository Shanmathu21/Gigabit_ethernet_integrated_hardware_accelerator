#include <stdio.h>  //The Standard Input/Output library
#include "xparameters.h"  /*Loads the hardware addresses specific to your Vivado design*/
#include "netif/xadapter.h" /* The Xilinx driver that bridges LwIP software to the physical Ethernet hardware */
#include "platform.h"
#include "platform_config.h"
#include "lwip/tcp.h"  /* Includes the core TCP functions */
#include "xil_printf.h"

/* Network Interface Structure */
static struct netif server_netif;
struct netif *echo_netif;

/* External Functions (Defined in your echo.c) */
extern int start_application();
void tcp_fasttmr(void);
void tcp_slowtmr(void);

/* Missing declaration in LwIP headers */
void lwip_init();

/* Hardware Timer Interrupt Flags  */
extern volatile int TcpFastTmrFlag;
extern volatile int TcpSlowTmrFlag;

int main()
{
    /* 1. Network Configuration Variables */
    ip_addr_t ipaddr, netmask, gw;

    /* The MAC address of the board (Must be unique) */
    unsigned char mac_ethernet_address[] = { 0x00, 0x0a, 0x35, 0x00, 0x01, 0x02 };

    /* 2. Initialize Platform (UART, Timers, Interrupts) */
    init_platform();
    xil_printf("\r\n\r\n--- FPGA TCP Accelerator Main ---\r\n");

    /* 3. Set Static IP Address: 192.168.1.10 */
    /* Gateway: 192.168.1.1 */
    /* Mask: 255.255.255.0 */
    IP4_ADDR(&ipaddr,  192, 168,   1, 10);
    IP4_ADDR(&netmask, 255, 255, 255,  0);
    IP4_ADDR(&gw,      192, 168,   1,  1);

    /* 4. Initialize LwIP Stack */
    lwip_init();
    echo_netif = &server_netif;

    /* 5. Add Network Interface */
    /* This connects the LwIP software to the Xilinx Ethernet Hardware */
    if (!xemac_add(echo_netif, &ipaddr, &netmask, &gw, mac_ethernet_address,
                   PLATFORM_EMAC_BASEADDR)) {
        xil_printf("Error adding Network Interface\r\n");
        return -1;
    }

    /* 6. Set Interface as Default and Up */
    netif_set_default(echo_netif);
    platform_enable_interrupts(); // Turn on the "Doorbell"
    netif_set_up(echo_netif);

    /* Print settings for verification */
    xil_printf("Board IP: %d.%d.%d.%d\r\n",
            ip4_addr1(&ipaddr), ip4_addr2(&ipaddr),
            ip4_addr3(&ipaddr), ip4_addr4(&ipaddr));

    /* 7. Start Your Application */
    /* This calls the function in your other file to open Port 7 */
    start_application();

    /* 8. The Infinite Engine Loop */
    while (1) {
        /* Handle TCP Timers (Retransmissions, Timeouts) */
        if (TcpFastTmrFlag) {
            tcp_fasttmr();
            TcpFastTmrFlag = 0;
        }
        if (TcpSlowTmrFlag) {
            tcp_slowtmr();
            TcpSlowTmrFlag = 0;
        }

        /* Check for Incoming Packets */
        /* If a packet arrives, this function triggers recv_callback */
        xemacif_input(echo_netif);

        /* NOTE: transfer_data() is REMOVED because we are a Server */
    }

    /* Cleanup (Never Reached) */
    cleanup_platform();
    return 0;
}
