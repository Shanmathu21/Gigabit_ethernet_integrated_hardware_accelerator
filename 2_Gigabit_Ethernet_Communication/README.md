# Stage 2: Bare-Metal Gigabit Ethernet Communication

A high-throughput LwIP TCP server on the ALINX AXU2CG. The default Xilinx drivers target the Marvell PHY on the ZCU102, so they had to be adapted for this board's Micrel KSZ9031 PHY.

## Folder layout

| Folder | Contents |
|---|---|
| `hardware/design_1.tcl` | Block design recreate script |
| `hardware/design_1_wrapper.xsa` | Exported hardware (Vitis platform) |
| `hardware/vivado_project/` | Vivado project: open `network.xpr` |
| `software/src/` | LwIP echo server (`main.c`, `echo.c`, platform files) |
| `host/Giga_bit.py` | PC script that sends 1 GB in 64 KB chunks and reports throughput |
| `docs/` | Block design, connection and result screenshots |

## Block design

![Stage 2 Vivado block design](docs/Block_Design.png)

A **PS-only** design: just the Zynq UltraScale+ MPSoC block, with no PL logic. Ethernet is handled by the PS's hard **GEM3** MAC:

| Setting | Value |
|---|---|
| MAC | GEM3 |
| PHY interface | RGMII on **MIO 64–75** |
| MDIO | **MIO 76–77** |
| PHY | Micrel KSZ9031 (PHY address 1, ID 0x22) |

## Method

1. **Hardware:** enable GEM3 + MDIO in the PS (table above).
2. **Driver:** patched `xemacpsif` for the Micrel KSZ9031 PHY.
3. **Stack tuning:** larger LwIP memory and TCP windows.
4. **Verification:** Python throughput test from the PC.

## Challenges and fixes

### 1. Link speed detected as 0 Mbps

![Link speed 0](docs/Failure_2.jpeg)

The PHY was detected (address 1, ID `0x22`) and auto-negotiation completed, but the driver reported `link speed for phy address 1: 0`, so the server would not start. The stock driver reads the Marvell status register `0x11`; the KSZ9031 reports speed in register `0x1F`.

**Fix:** rewrote `get_IEEE_phy_speed` to detect the Micrel ID and read register `0x1F` (bit 6 = 1000 Mbps):

```c
if (phy_identity == MICREL_PHY_IDENTIFIER) {
    XEmacPs_PhyRead(xemacpsp, phy_addr, 0x1f, &temp);
    if ((temp & 0x40) == 0x40) return 1000;
}
```

### 2. Unstable link after the speed fix

![Link toggling](docs/Failure_1.jpeg)

With the speed fix, the link came up at 1000 Mbps and the echo server started on `192.168.1.10:7`, but the link then kept switching between `Ethernet Link down` and `Ethernet Link up`.

### 3. Low throughput (33 Mbps)

The default `tcp_wnd` was 2048 bytes. At 0.5 ms latency: 2048 × 8 / 0.0005 s ≈ **32.7 Mbps** maximum.
**Fix (BSP):** `tcp_wnd` = 65535, `tcp_snd_buf` = 65535, `mem_size` = 512 KB.

### 4. `#error MEMP_NUM_TCP_SEG < TCP_SND_QUEUELEN`

The larger buffers needed more TCP segments than the 256 allocated. **Fix (BSP):** `memp_n_tcp_seg` = 1024.

## Results

### Stable connection

![Successful connection](docs/Sucess_Connection.jpeg)

Auto-negotiation completes at **1000 Mbps**. DHCP times out (direct PC link), so the board falls back to the static IP **192.168.1.10** (netmask 255.255.255.0, gateway 192.168.1.1), starts the TCP echo server on **port 7**, and the link stays up. The *"Not a Marvell or TI or Realtek PHY"* warning is expected for the Micrel PHY.

### Reachability (ping)

![Ping test](docs/LWip_connection.jpeg)

4/4 ICMP replies, **0% loss**, round-trip time **< 1 ms**: the LwIP stack responds correctly.

### Echo test (PuTTY)

![Echo verification](docs/Echo_Code_Verify.jpeg)

A raw PuTTY session to `192.168.1.10` echoes every character back. Each character appears twice (`1122…`, `MMAATTHHUU`): once from PuTTY's local echo and once from the board.

### Throughput

![1 GB throughput test](docs/Results.jpeg)

| Metric | Value |
|---|---|
| Physical link | 1000BASE-T |
| Data sent | 1.0 GB (64 KB chunks) |
| Time | 22.33 s |
| **Throughput** | **384.73 Mbps** |
| Result | **PASS**: Gigabit verified (> 100 Mbps, so faster than Fast Ethernet) |

## Rebuild

1. Open `hardware/vivado_project/network.xpr` in Vivado 2020.1 → Generate Bitstream → Export Hardware.
2. In Vitis: platform from `hardware/design_1_wrapper.xsa`, enable **lwip211** with the BSP settings above, then import `software/src/`.
3. Set the PC's IP to the `192.168.1.x` subnet and run `python host/Giga_bit.py`.
