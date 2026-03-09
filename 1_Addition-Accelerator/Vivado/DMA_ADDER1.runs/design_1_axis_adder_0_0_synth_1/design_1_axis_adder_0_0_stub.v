// Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2020.1 (win64) Build 2902540 Wed May 27 19:54:49 MDT 2020
// Date        : Mon Dec 15 13:17:06 2025
// Host        : LAPTOP-LAL6DLK1 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ design_1_axis_adder_0_0_stub.v
// Design      : design_1_axis_adder_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xczu2cg-sfvc784-1-e
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* X_CORE_INFO = "axis_adder,Vivado 2020.1" *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix(aclk, aresetn, s_axis_a_tdata, s_axis_a_tkeep, 
  s_axis_a_tlast, s_axis_a_tvalid, s_axis_a_tready, s_axis_b_tdata, s_axis_b_tkeep, 
  s_axis_b_tlast, s_axis_b_tvalid, s_axis_b_tready, m_axis_sum_tdata, m_axis_sum_tkeep, 
  m_axis_sum_tlast, m_axis_sum_tvalid, m_axis_sum_tready)
/* synthesis syn_black_box black_box_pad_pin="aclk,aresetn,s_axis_a_tdata[31:0],s_axis_a_tkeep[3:0],s_axis_a_tlast,s_axis_a_tvalid,s_axis_a_tready,s_axis_b_tdata[31:0],s_axis_b_tkeep[3:0],s_axis_b_tlast,s_axis_b_tvalid,s_axis_b_tready,m_axis_sum_tdata[31:0],m_axis_sum_tkeep[3:0],m_axis_sum_tlast,m_axis_sum_tvalid,m_axis_sum_tready" */;
  input aclk;
  input aresetn;
  input [31:0]s_axis_a_tdata;
  input [3:0]s_axis_a_tkeep;
  input s_axis_a_tlast;
  input s_axis_a_tvalid;
  output s_axis_a_tready;
  input [31:0]s_axis_b_tdata;
  input [3:0]s_axis_b_tkeep;
  input s_axis_b_tlast;
  input s_axis_b_tvalid;
  output s_axis_b_tready;
  output [31:0]m_axis_sum_tdata;
  output [3:0]m_axis_sum_tkeep;
  output m_axis_sum_tlast;
  output m_axis_sum_tvalid;
  input m_axis_sum_tready;
endmodule
