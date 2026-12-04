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

The repository has one folder per development stage. Each stage uses the same sub-folders:
**`hardware/`** (Vivado) · **`software/`** (Vitis, runs on the board) · **`host/`** (Python, runs on the PC) · **`docs/`** (screenshots).

```
gigabit_ethernet_integrated_hardware_accelerator/
│
├── README.md                              # this file
├── .gitignore                             # keeps Vivado/Vitis build output out of git
├── docs/                                  # project-wide docs (report, slides, diagrams)
│
├── 1_Addition_Accelerator/                # STAGE 1: FPGA vector-addition accelerator
│   ├── README.md
│   ├── hardware/
│   │   ├── design_1.tcl                   # block design recreate script
│   │   ├── design_1_wrapper.xsa           # exported hardware → Vitis platform (also used by Stage 3)
│   │   ├── design_1_wrapper.bit           # bitstream
│   │   └── vivado_project/
│   │       ├── DMA_ADDER1.xpr             # ← open this in Vivado
│   │       └── DMA_ADDER1.srcs/
│   │           └── sources_1/
│   │               ├── new/axis_adder.v   # custom AXI-Stream adder (RTL)
│   │               └── bd/design_1/       # block design: PS + 2× AXI DMA + adder + GEM3
│   ├── software/
│   │   └── src/
│   │       ├── main.c                     # DMA setup, cache flush/invalidate, verification
│   │       ├── platform.c / .h
│   │       ├── platform_config.h
│   │       └── lscript.ld                 # linker script
│   └── docs/
│       ├── Block_Design.jpeg
│       └── Results.jpeg
│
├── 2_Gigabit_Ethernet_Communication/      # STAGE 2: bare-metal LwIP Gigabit TCP server
│   ├── README.md
│   ├── hardware/
│   │   ├── design_1.tcl
│   │   ├── design_1_wrapper.xsa
│   │   └── vivado_project/
│   │       ├── network.xpr                # ← open this in Vivado
│   │       └── network.srcs/              # PS-only design, GEM3 RGMII (MIO 64–75, MDIO 76–77)
│   ├── software/
│   │   └── src/
│   │       ├── main.c                     # LwIP init, static IP 192.168.1.10
│   │       ├── echo.c                     # TCP echo server (port 7)
│   │       ├── platform*.c / .h           # platform support (zynqmp used)
│   │       ├── i2c_access.c, iic_phyreset.c, sfp.c, si5324.c
│   │       └── lscript.ld
│   ├── host/
│   │   └── Giga_bit.py                    # 1 GB throughput test
│   └── docs/
│       ├── Block_Design.png
│       ├── Failure_2.jpeg                 # link speed 0 Mbps (Micrel PHY issue)
│       ├── Failure_1.jpeg                 # link toggling up/down
│       ├── Sucess_Connection.jpeg         # 1000 Mbps link, server up
│       ├── LWip_connection.jpeg           # ping test
│       ├── Echo_Code_Verify.jpeg          # PuTTY echo test
│       └── Results.jpeg                   # 384.73 Mbps
│
└── 3_Integrated_System/                   # STAGE 3: network-attached accelerator
    ├── README.md                          # hardware = Stage 1 design (GEM3 Gigabit enabled)
    ├── software/
    │   └── src/
    │       ├── main.c                     # LwIP init, static IP
    │       ├── echo.c                     # TCP RX → DMA → axis_adder → TCP TX
    │       ├── platform*.c / .h
    │       ├── i2c_access.c, iic_phyreset.c, sfp.c, si5324.c
    │       └── lscript.ld
    ├── host/
    │   └── Verify.py                      # sends random ints, checks +5, measures speed
    └── docs/
        └── results.jpeg                   # 352.40 Mbps, PASS
```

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
* **Hardware:** Reuses the Stage 1 accelerator architecture unchanged, with GEM3 Gigabit Ethernet enabled in the PS.
* **Features:**
    * **Static IP:** Hardcoded address (`192.168.1.10`) for deterministic connection.
    * **Verification:** Includes a Python client script to send random integers and verify the FPGA output.

---

## ⚙️ Key Technical Features

* **Heterogeneous Computing:** Uses ARM Cortex-A53 for network management and FPGA Fabric (PL) for math operations. 
* **RGMII Interface:** GEM3 on MIO 64–75 (MDIO on MIO 76–77), with a patched driver for the board's Micrel KSZ9031 PHY.
* **Cache Management:** Implements strict `Xil_DCacheFlushRange` and `Xil_DCacheInvalidateRange` ordering to ensure data integrity between the CPU and DMA.
* **Performance Tuning:**
    * **TCP Window:** 65535 Bytes (Max Standard).
    * **Packet Size:** Jumbo frame support enabled in software buffers.

---

## 🏗️ System Architecture (Stage 3)

```mermaid
flowchart LR
    PC["Host PC<br/>Python client"] <-->|"TCP port 7<br/>1 Gbps RGMII"| GEM3

    subgraph PS["Zynq UltraScale+ PS (Cortex-A53)"]
        GEM3["GEM3 MAC + LwIP"] --> APP["Bare-metal app<br/>cache flush / invalidate"]
    end

    APP <--> DDR[("DDR4")]

    subgraph PL["Programmable Logic"]
        DMA1["axi_dma_1 MM2S<br/>List B"] --> ADD["axis_adder"]
        DMA0R["axi_dma_0 MM2S<br/>List A"] --> ADD
        ADD --> DMA0W["axi_dma_0 S2MM<br/>Sum"]
    end

    DDR --> DMA0R
    DDR --> DMA1
    DMA0W --> DDR
```

Vivado block design (Stage 1, reused in Stage 3):

![Block design](1_Addition_Accelerator/docs/Block_Design.jpeg)

---

## 📊 Results Summary

| Stage | Test | Result |
|---|---|---|
| 1. Addition Accelerator | Dual-DMA vector addition (UART) | All outputs correct (100+1=101, 200+2=202, 50+5=55) |
| 2. Gigabit Ethernet | 1 GB TCP transfer, 64 KB chunks | **384.73 Mbps** in 22.33 s, 1000BASE-T link, ping < 1 ms, 0% loss |
| 3. Integrated System | 1249.69 MB through the FPGA adder | **352.40 Mbps** in 29.75 s, all results = input + 5 (**PASS**) |

Details and screenshots are in each stage's README.

---
     
