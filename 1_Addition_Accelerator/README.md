# Stage 1: Parallel Vector Addition Accelerator

Offloads the sum of two integer lists from the ARM Cortex-A53 (PS) to the FPGA fabric (PL). Both lists are fetched from DDR in parallel, added in hardware, and written back to DDR over AXI.

> This hardware design (with GEM3 Gigabit Ethernet enabled) is reused unchanged in **Stage 3**.

## Folder layout

| Folder | Contents |
|---|---|
| `hardware/design_1.tcl` | Block design recreate script |
| `hardware/design_1_wrapper.xsa` | Exported hardware (Vitis platform) |
| `hardware/design_1_wrapper.bit` | Bitstream |
| `hardware/vivado_project/` | Vivado project: open `DMA_ADDER1.xpr`. Custom IP: `DMA_ADDER1.srcs/sources_1/new/axis_adder.v` |
| `software/src/` | Bare-metal Vitis application (`main.c`) |
| `docs/` | Block design and result screenshots |

## Block design

![Stage 1 Vivado block design](docs/Block_Design.jpeg)

| Block | Role |
|---|---|
| `zynq_ultra_ps_e_0` | Zynq UltraScale+ PS. `M_AXI_HPM0/HPM1_FPD` control the DMAs; `S_AXI_HPC0/HPC1_FPD` give them DDR access; `pl_ps_irq0/1` receive DMA interrupts; `pl_clk0` clocks the PL. GEM3 Ethernet is enabled inside the PS |
| `axi_dma_0` | MM2S + S2MM, Simple (register) mode, Scatter-Gather **off**. Streams **List A** in and writes the **Sum** back |
| `axi_dma_1` | MM2S only. Streams **List B** in parallel |
| `axis_adder_0` | Custom RTL module: `s_axis_a` + `s_axis_b` → `m_axis_sum` |
| `axi_smc`, `axi_smc1` | AXI SmartConnects: DMA memory masters → `S_AXI_HPC0_FPD` / `S_AXI_HPC1_FPD` |
| `ps8_0_axi_periph`, `ps8_0_axi_periph1` | AXI Interconnects: PS → DMA AXI-Lite control registers |
| `xlconcat_0`, `xlconcat_1` | Combine the DMA interrupt lines into `pl_ps_irq0` / `pl_ps_irq1` |
| `system_ila_0`, `system_ila_1` | Integrated Logic Analyzers that probe the AXI / AXI-Stream buses for debugging |
| `rst_ps8_0_99M` | Processor System Reset for the PL clock domain |

```
DDR ─► axi_dma_1 (MM2S) ── List B ──┐
                                    ├─► axis_adder ── Sum ─► axi_dma_0 (S2MM) ─► DDR
DDR ─► axi_dma_0 (MM2S) ── List A ──┘
```

## Software flow

1. Initialize both DMA drivers (Simple / register mode).
2. Fill List A and List B in DDR.
3. `Xil_DCacheFlushRange` to push the data from cache to DDR.
4. Start DMA 0 S2MM (result) → DMA 1 MM2S (List B) → DMA 0 MM2S (List A).
5. Poll until not busy, then `Xil_DCacheInvalidateRange` and check the results.

## Challenges and fixes

| Issue | Root cause | Fix |
|---|---|---|
| Driver reported the DMA was in "SG Mode" | Scatter-Gather was enabled by default in Vivado, but the driver uses SimpleTransfer | Unchecked **Enable Scatter Gather Engine** on both DMAs |
| "Exit breakpoint of FSBL not hit" | FSBL hung during initialization | Disabled **Use FSBL flow for initialization**; initialized via `psu_init.tcl` over JTAG |
| `[BD 41-1699] No ports found` | `axis_adder.v` was added to the BD before it was saved | Saved the file with correct ports, then ran **Refresh Hierarchy** |

## Result

![Stage 1 serial output](docs/Results.jpeg)

UART output (COM17, 115200 baud) after boot: every element matches `A + B`, which shows the dual-DMA → adder → DDR path and the cache flush/invalidate order work correctly.

| Index | A | B | FPGA result |
|---|---|---|---|
| 0 | 100 | 1 | 101 ✅ |
| 1 | 200 | 2 | 202 ✅ |
| 2 | 50 | 5 | 55 ✅ |

> The `PMU-FW is not running` line comes from the JTAG boot without PMU firmware and does not affect this bare-metal application.

## Rebuild

1. Open `hardware/vivado_project/DMA_ADDER1.xpr` in Vivado 2020.1 → Generate Bitstream → Export Hardware (include bitstream).
2. In Vitis: new platform from `hardware/design_1_wrapper.xsa` → empty application → import `software/src/`.
