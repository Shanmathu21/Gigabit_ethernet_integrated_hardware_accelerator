// Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2020.1 (win64) Build 2902540 Wed May 27 19:54:49 MDT 2020
// Date        : Tue Dec 16 14:50:37 2025
// Host        : LAPTOP-LAL6DLK1 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               d:/FPGA/network/network.srcs/sources_1/bd/design_1/ip/design_1_zynq_ultra_ps_e_0_0/design_1_zynq_ultra_ps_e_0_0_stub.v
// Design      : design_1_zynq_ultra_ps_e_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xczu2cg-sfvc784-1-e
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* X_CORE_INFO = "zynq_ultra_ps_e_v3_3_2_zynq_ultra_ps_e,Vivado 2020.1" *)
module design_1_zynq_ultra_ps_e_0_0(emio_sdio1_clkout, emio_sdio1_fb_clk_in, 
  emio_sdio1_cmdout, emio_sdio1_cmdin, emio_sdio1_cmdena, emio_sdio1_datain, 
  emio_sdio1_dataout, emio_sdio1_dataena, emio_sdio1_cd_n, emio_sdio1_ledcontrol, 
  emio_sdio1_bus_volt, pl_resetn0, pl_clk0)
/* synthesis syn_black_box black_box_pad_pin="emio_sdio1_clkout,emio_sdio1_fb_clk_in,emio_sdio1_cmdout,emio_sdio1_cmdin,emio_sdio1_cmdena,emio_sdio1_datain[3:0],emio_sdio1_dataout[3:0],emio_sdio1_dataena[3:0],emio_sdio1_cd_n,emio_sdio1_ledcontrol,emio_sdio1_bus_volt[2:0],pl_resetn0,pl_clk0" */;
  output emio_sdio1_clkout;
  input emio_sdio1_fb_clk_in;
  output emio_sdio1_cmdout;
  input emio_sdio1_cmdin;
  output emio_sdio1_cmdena;
  input [3:0]emio_sdio1_datain;
  output [3:0]emio_sdio1_dataout;
  output [3:0]emio_sdio1_dataena;
  input emio_sdio1_cd_n;
  output emio_sdio1_ledcontrol;
  output [2:0]emio_sdio1_bus_volt;
  output pl_resetn0;
  output pl_clk0;
endmodule
