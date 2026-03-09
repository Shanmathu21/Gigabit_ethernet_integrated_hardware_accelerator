# Gigabit Ethernet-Integrated Hardware Accelerator

**Platform:** ALINX AXU2CG (Zynq UltraScale+ XCZU2CG)  
**Tools:** Vivado/Vitis 2020.1, LwIP 2.1.1, Python 3

---

## 📖 Overview

This repository contains the source code and hardware designs for a **Network-Attached Compute Engine**. The project bridges high-performance FPGA logic with Gigabit Ethernet networking, allowing a standard PC to offload Vector Addition to the Zynq UltraScale+ device via TCP/IP.

The project is divided into three incremental stages:
1.  **Hardware Acceleration:** FPGA logic design and DMA control.
2.  **Gigabit Networking:** Bare-metal TCP/IP server optimization.
3.  **Integrated System:** The final merged pipeline.

---

## 📂 Repository Structure

This repository is organized into three distinct folders corresponding to the development phases:

### `1_Addition_Accelerator`
* **Focus:** Offloading vector addition to the PL fabric using AXI DMA.
* **Key Components:**
    * **Dual AXI DMA:** Two engines configured for parallel data fetching.
    * **Custom IP:** `axis_adder` (Verilog) for stream-based integer addition.
    * **Software:** Standalone C application demonstrating Cache Coherency (Flush/Invalidate).

### `2_Gigabit_Ethernet_Communication`
* **Focus:** Establishing a stable high-throughput TCP/IP server.
* **Key Components:**
    * **LwIP Stack:** Tuned for bare-metal performance.
    * **BSP Optimization:** TCP Window expanded to 65535 bytes; Heap increased to 512KB.

### `3_Integrated_System` 
* **Focus:** The complete Network-Attached Accelerator pipeline.
* **Features:**
    * **Static IP:** Hardcoded address (`192.168.1.10`) for deterministic connection.
    * **Verification:** Includes a Python client script to send random integers and verify the FPGA output.

---

## ⚙️ Key Technical Features

* **Heterogeneous Computing:** Uses ARM Cortex-A53 for network management and FPGA Fabric (PL) for math operations. 
* **RGMII Interface:** Optimized GEM3 configuration for the ALINX carrier board.
* **Cache Management:** Implements strict `Xil_DCacheFlushRange` and `Xil_DCacheInvalidateRange` ordering to ensure data integrity between the CPU and DMA.
* **Performance Tuning:**
    * **TCP Window:** 65535 Bytes (Max Standard).
    * **Packet Size:** Jumbo frame support enabled in software buffers.

---

## 🚀 Getting Started

### Prerequisites
* **Hardware:** ALINX AXU2CG (or compatible Zynq UltraScale+ board).
* **Network:** Ethernet cable connecting the board directly to a PC (Static IP subnet `192.168.1.x`).
* **Software:** Xilinx Vitis / Vivado 2020.x.

     