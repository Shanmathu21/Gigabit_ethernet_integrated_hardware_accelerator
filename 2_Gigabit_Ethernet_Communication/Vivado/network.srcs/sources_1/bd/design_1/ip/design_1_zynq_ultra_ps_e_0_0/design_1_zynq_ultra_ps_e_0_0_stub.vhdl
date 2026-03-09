-- Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2020.1 (win64) Build 2902540 Wed May 27 19:54:49 MDT 2020
-- Date        : Tue Dec 16 14:50:37 2025
-- Host        : LAPTOP-LAL6DLK1 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub
--               d:/FPGA/network/network.srcs/sources_1/bd/design_1/ip/design_1_zynq_ultra_ps_e_0_0/design_1_zynq_ultra_ps_e_0_0_stub.vhdl
-- Design      : design_1_zynq_ultra_ps_e_0_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xczu2cg-sfvc784-1-e
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity design_1_zynq_ultra_ps_e_0_0 is
  Port ( 
    emio_sdio1_clkout : out STD_LOGIC;
    emio_sdio1_fb_clk_in : in STD_LOGIC;
    emio_sdio1_cmdout : out STD_LOGIC;
    emio_sdio1_cmdin : in STD_LOGIC;
    emio_sdio1_cmdena : out STD_LOGIC;
    emio_sdio1_datain : in STD_LOGIC_VECTOR ( 3 downto 0 );
    emio_sdio1_dataout : out STD_LOGIC_VECTOR ( 3 downto 0 );
    emio_sdio1_dataena : out STD_LOGIC_VECTOR ( 3 downto 0 );
    emio_sdio1_cd_n : in STD_LOGIC;
    emio_sdio1_ledcontrol : out STD_LOGIC;
    emio_sdio1_bus_volt : out STD_LOGIC_VECTOR ( 2 downto 0 );
    pl_resetn0 : out STD_LOGIC;
    pl_clk0 : out STD_LOGIC
  );

end design_1_zynq_ultra_ps_e_0_0;

architecture stub of design_1_zynq_ultra_ps_e_0_0 is
attribute syn_black_box : boolean;
attribute black_box_pad_pin : string;
attribute syn_black_box of stub : architecture is true;
attribute black_box_pad_pin of stub : architecture is "emio_sdio1_clkout,emio_sdio1_fb_clk_in,emio_sdio1_cmdout,emio_sdio1_cmdin,emio_sdio1_cmdena,emio_sdio1_datain[3:0],emio_sdio1_dataout[3:0],emio_sdio1_dataena[3:0],emio_sdio1_cd_n,emio_sdio1_ledcontrol,emio_sdio1_bus_volt[2:0],pl_resetn0,pl_clk0";
attribute X_CORE_INFO : string;
attribute X_CORE_INFO of stub : architecture is "zynq_ultra_ps_e_v3_3_2_zynq_ultra_ps_e,Vivado 2020.1";
begin
end;
