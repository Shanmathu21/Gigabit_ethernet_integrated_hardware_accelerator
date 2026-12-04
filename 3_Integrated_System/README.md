# Stage 3: Integrated System (Network-Attached Accelerator)

Combines Stage 1 and Stage 2. The PC sends integers over Gigabit Ethernet; the board adds a constant to each one in the FPGA (`axis_adder` via the dual AXI DMAs) and sends the results back over TCP.

## Hardware

**Reuses the Stage 1 hardware unchanged:** [`../1_Addition_Accelerator/hardware/`](../1_Addition_Accelerator/hardware/) (block design: [Stage 1 README](../1_Addition_Accelerator/README.md#block-design)).
The only addition to the initial accelerator architecture is **GEM3 Gigabit Ethernet** enabled in the Zynq PS (RGMII on MIO 64–75, MDIO on MIO 76–77), which is already part of that design.

## Architecture

```mermaid
flowchart LR
    PC["Host PC<br/>host/Verify.py"] <-->|"TCP port 7<br/>1 Gbps RGMII"| GEM3

    subgraph PS["Zynq UltraScale+ PS (Cortex-A53)"]
        GEM3["GEM3 MAC + LwIP"] --> APP["echo.c<br/>copy payload to DDR<br/>cache flush / invalidate"]
    end

    APP <--> DDR[("DDR4")]

    subgraph PL["Programmable Logic"]
        DMA1["axi_dma_1 MM2S<br/>List B = constant 5"] --> ADD["axis_adder"]
        DMA0R["axi_dma_0 MM2S<br/>List A = received data"] --> ADD
        ADD --> DMA0W["axi_dma_0 S2MM<br/>Sum"]
    end

    DDR --> DMA0R
    DDR --> DMA1
    DMA0W --> DDR
```

## Folder layout

| Folder | Contents |
|---|---|
| `software/src/` | LwIP TCP server + DMA accelerator control (`main.c`, `echo.c`) |
| `host/Verify.py` | Sends random integers in 64 KB chunks, checks the FPGA results, and measures speed |
| `docs/` | Result screenshots |

## How it works

1. **Static IP** `192.168.1.10`, TCP port `7`.
2. A received TCP payload is copied to DDR → cache flush → DMA 0 streams the data (List A), DMA 1 streams the constant (`ADD_CONSTANT = 5`) as List B.
3. `axis_adder` outputs A + B → DMA 0 S2MM writes the result to DDR → cache invalidate.
4. The result is sent back to the PC over TCP.

## Result

![Stage 3 jumbo-chunk test](docs/results.jpeg)

The host script sent **20,000 chunks of 64 KB (1249.69 MB)** of random integers. Every returned value was checked against `input + 5`.

| Metric | Value |
|---|---|
| Chunk size | 64 KB |
| Total data | 1249.69 MB |
| Time | 29.75 s |
| **Throughput** | **352.40 Mbps** (incl. FPGA processing) |
| Logic check | **PASS**: FPGA added +5 correctly |

Compared with the plain echo server in Stage 2 (384.73 Mbps), routing every packet through the DMA + adder costs only about **8%** throughput.

## Rebuild

1. Use `../1_Addition_Accelerator/hardware/design_1_wrapper.xsa` to create the Vitis platform.
2. Enable **lwip211** with the same BSP tuning as Stage 2 (`tcp_wnd` 65535, `tcp_snd_buf` 65535, `mem_size` 512 KB, `memp_n_tcp_seg` 1024).
3. Import `software/src/`, build, and run.
4. On the PC: `python host/Verify.py`.
