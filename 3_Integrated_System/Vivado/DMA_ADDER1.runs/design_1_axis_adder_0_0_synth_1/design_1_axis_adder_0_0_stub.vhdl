-- Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2020.1 (win64) Build 2902540 Wed May 27 19:54:49 MDT 2020
-- Date        : Mon Dec 15 13:17:06 2025
-- Host        : LAPTOP-LAL6DLK1 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
--               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ design_1_axis_adder_0_0_stub.vhdl
-- Design      : design_1_axis_adder_0_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xczu2cg-sfvc784-1-e
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  Port ( 
    aclk : in STD_LOGIC;
    aresetn : in STD_LOGIC;
    s_axis_a_tdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axis_a_tkeep : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axis_a_tlast : in STD_LOGIC;
    s_axis_a_tvalid : in STD_LOGIC;
    s_axis_a_tready : out STD_LOGIC;
    s_axis_b_tdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axis_b_tkeep : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axis_b_tlast : in STD_LOGIC;
    s_axis_b_tvalid : in STD_LOGIC;
    s_axis_b_tready : out STD_LOGIC;
    m_axis_sum_tdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axis_sum_tkeep : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axis_sum_tlast : out STD_LOGIC;
    m_axis_sum_tvalid : out STD_LOGIC;
    m_axis_sum_tready : in STD_LOGIC
  );

end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix;

architecture stub of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
attribute syn_black_box : boolean;
attribute black_box_pad_pin : string;
attribute syn_black_box of stub : architecture is true;
attribute black_box_pad_pin of stub : architecture is "aclk,aresetn,s_axis_a_tdata[31:0],s_axis_a_tkeep[3:0],s_axis_a_tlast,s_axis_a_tvalid,s_axis_a_tready,s_axis_b_tdata[31:0],s_axis_b_tkeep[3:0],s_axis_b_tlast,s_axis_b_tvalid,s_axis_b_tready,m_axis_sum_tdata[31:0],m_axis_sum_tkeep[3:0],m_axis_sum_tlast,m_axis_sum_tvalid,m_axis_sum_tready";
attribute X_CORE_INFO : string;
attribute X_CORE_INFO of stub : architecture is "axis_adder,Vivado 2020.1";
begin
end;
