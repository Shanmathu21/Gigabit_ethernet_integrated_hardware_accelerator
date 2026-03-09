-- Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2020.1 (win64) Build 2902540 Wed May 27 19:54:49 MDT 2020
-- Date        : Mon Dec 15 13:17:06 2025
-- Host        : LAPTOP-LAL6DLK1 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
--               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ design_1_axis_adder_0_0_sim_netlist.vhdl
-- Design      : design_1_axis_adder_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xczu2cg-sfvc784-1-e
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_axis_adder is
  port (
    m_axis_sum_tdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axis_a_tdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axis_b_tdata : in STD_LOGIC_VECTOR ( 31 downto 0 )
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_axis_adder;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_axis_adder is
  signal \m_axis_sum_tdata[0]_INST_0_i_1_n_0\ : STD_LOGIC;
  signal \m_axis_sum_tdata[0]_INST_0_i_2_n_0\ : STD_LOGIC;
  signal \m_axis_sum_tdata[0]_INST_0_i_3_n_0\ : STD_LOGIC;
  signal \m_axis_sum_tdata[0]_INST_0_i_4_n_0\ : STD_LOGIC;
  signal \m_axis_sum_tdata[0]_INST_0_i_5_n_0\ : STD_LOGIC;
  signal \m_axis_sum_tdata[0]_INST_0_i_6_n_0\ : STD_LOGIC;
  signal \m_axis_sum_tdata[0]_INST_0_i_7_n_0\ : STD_LOGIC;
  signal \m_axis_sum_tdata[0]_INST_0_i_8_n_0\ : STD_LOGIC;
  signal \m_axis_sum_tdata[0]_INST_0_n_0\ : STD_LOGIC;
  signal \m_axis_sum_tdata[0]_INST_0_n_1\ : STD_LOGIC;
  signal \m_axis_sum_tdata[0]_INST_0_n_2\ : STD_LOGIC;
  signal \m_axis_sum_tdata[0]_INST_0_n_3\ : STD_LOGIC;
  signal \m_axis_sum_tdata[0]_INST_0_n_4\ : STD_LOGIC;
  signal \m_axis_sum_tdata[0]_INST_0_n_5\ : STD_LOGIC;
  signal \m_axis_sum_tdata[0]_INST_0_n_6\ : STD_LOGIC;
  signal \m_axis_sum_tdata[0]_INST_0_n_7\ : STD_LOGIC;
  signal \m_axis_sum_tdata[16]_INST_0_i_1_n_0\ : STD_LOGIC;
  signal \m_axis_sum_tdata[16]_INST_0_i_2_n_0\ : STD_LOGIC;
  signal \m_axis_sum_tdata[16]_INST_0_i_3_n_0\ : STD_LOGIC;
  signal \m_axis_sum_tdata[16]_INST_0_i_4_n_0\ : STD_LOGIC;
  signal \m_axis_sum_tdata[16]_INST_0_i_5_n_0\ : STD_LOGIC;
  signal \m_axis_sum_tdata[16]_INST_0_i_6_n_0\ : STD_LOGIC;
  signal \m_axis_sum_tdata[16]_INST_0_i_7_n_0\ : STD_LOGIC;
  signal \m_axis_sum_tdata[16]_INST_0_i_8_n_0\ : STD_LOGIC;
  signal \m_axis_sum_tdata[16]_INST_0_n_0\ : STD_LOGIC;
  signal \m_axis_sum_tdata[16]_INST_0_n_1\ : STD_LOGIC;
  signal \m_axis_sum_tdata[16]_INST_0_n_2\ : STD_LOGIC;
  signal \m_axis_sum_tdata[16]_INST_0_n_3\ : STD_LOGIC;
  signal \m_axis_sum_tdata[16]_INST_0_n_4\ : STD_LOGIC;
  signal \m_axis_sum_tdata[16]_INST_0_n_5\ : STD_LOGIC;
  signal \m_axis_sum_tdata[16]_INST_0_n_6\ : STD_LOGIC;
  signal \m_axis_sum_tdata[16]_INST_0_n_7\ : STD_LOGIC;
  signal \m_axis_sum_tdata[24]_INST_0_i_1_n_0\ : STD_LOGIC;
  signal \m_axis_sum_tdata[24]_INST_0_i_2_n_0\ : STD_LOGIC;
  signal \m_axis_sum_tdata[24]_INST_0_i_3_n_0\ : STD_LOGIC;
  signal \m_axis_sum_tdata[24]_INST_0_i_4_n_0\ : STD_LOGIC;
  signal \m_axis_sum_tdata[24]_INST_0_i_5_n_0\ : STD_LOGIC;
  signal \m_axis_sum_tdata[24]_INST_0_i_6_n_0\ : STD_LOGIC;
  signal \m_axis_sum_tdata[24]_INST_0_i_7_n_0\ : STD_LOGIC;
  signal \m_axis_sum_tdata[24]_INST_0_i_8_n_0\ : STD_LOGIC;
  signal \m_axis_sum_tdata[24]_INST_0_n_1\ : STD_LOGIC;
  signal \m_axis_sum_tdata[24]_INST_0_n_2\ : STD_LOGIC;
  signal \m_axis_sum_tdata[24]_INST_0_n_3\ : STD_LOGIC;
  signal \m_axis_sum_tdata[24]_INST_0_n_4\ : STD_LOGIC;
  signal \m_axis_sum_tdata[24]_INST_0_n_5\ : STD_LOGIC;
  signal \m_axis_sum_tdata[24]_INST_0_n_6\ : STD_LOGIC;
  signal \m_axis_sum_tdata[24]_INST_0_n_7\ : STD_LOGIC;
  signal \m_axis_sum_tdata[8]_INST_0_i_1_n_0\ : STD_LOGIC;
  signal \m_axis_sum_tdata[8]_INST_0_i_2_n_0\ : STD_LOGIC;
  signal \m_axis_sum_tdata[8]_INST_0_i_3_n_0\ : STD_LOGIC;
  signal \m_axis_sum_tdata[8]_INST_0_i_4_n_0\ : STD_LOGIC;
  signal \m_axis_sum_tdata[8]_INST_0_i_5_n_0\ : STD_LOGIC;
  signal \m_axis_sum_tdata[8]_INST_0_i_6_n_0\ : STD_LOGIC;
  signal \m_axis_sum_tdata[8]_INST_0_i_7_n_0\ : STD_LOGIC;
  signal \m_axis_sum_tdata[8]_INST_0_i_8_n_0\ : STD_LOGIC;
  signal \m_axis_sum_tdata[8]_INST_0_n_0\ : STD_LOGIC;
  signal \m_axis_sum_tdata[8]_INST_0_n_1\ : STD_LOGIC;
  signal \m_axis_sum_tdata[8]_INST_0_n_2\ : STD_LOGIC;
  signal \m_axis_sum_tdata[8]_INST_0_n_3\ : STD_LOGIC;
  signal \m_axis_sum_tdata[8]_INST_0_n_4\ : STD_LOGIC;
  signal \m_axis_sum_tdata[8]_INST_0_n_5\ : STD_LOGIC;
  signal \m_axis_sum_tdata[8]_INST_0_n_6\ : STD_LOGIC;
  signal \m_axis_sum_tdata[8]_INST_0_n_7\ : STD_LOGIC;
  signal \NLW_m_axis_sum_tdata[24]_INST_0_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 7 to 7 );
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of \m_axis_sum_tdata[0]_INST_0\ : label is 35;
  attribute ADDER_THRESHOLD of \m_axis_sum_tdata[16]_INST_0\ : label is 35;
  attribute ADDER_THRESHOLD of \m_axis_sum_tdata[24]_INST_0\ : label is 35;
  attribute ADDER_THRESHOLD of \m_axis_sum_tdata[8]_INST_0\ : label is 35;
begin
\m_axis_sum_tdata[0]_INST_0\: unisim.vcomponents.CARRY8
     port map (
      CI => '0',
      CI_TOP => '0',
      CO(7) => \m_axis_sum_tdata[0]_INST_0_n_0\,
      CO(6) => \m_axis_sum_tdata[0]_INST_0_n_1\,
      CO(5) => \m_axis_sum_tdata[0]_INST_0_n_2\,
      CO(4) => \m_axis_sum_tdata[0]_INST_0_n_3\,
      CO(3) => \m_axis_sum_tdata[0]_INST_0_n_4\,
      CO(2) => \m_axis_sum_tdata[0]_INST_0_n_5\,
      CO(1) => \m_axis_sum_tdata[0]_INST_0_n_6\,
      CO(0) => \m_axis_sum_tdata[0]_INST_0_n_7\,
      DI(7 downto 0) => s_axis_a_tdata(7 downto 0),
      O(7 downto 0) => m_axis_sum_tdata(7 downto 0),
      S(7) => \m_axis_sum_tdata[0]_INST_0_i_1_n_0\,
      S(6) => \m_axis_sum_tdata[0]_INST_0_i_2_n_0\,
      S(5) => \m_axis_sum_tdata[0]_INST_0_i_3_n_0\,
      S(4) => \m_axis_sum_tdata[0]_INST_0_i_4_n_0\,
      S(3) => \m_axis_sum_tdata[0]_INST_0_i_5_n_0\,
      S(2) => \m_axis_sum_tdata[0]_INST_0_i_6_n_0\,
      S(1) => \m_axis_sum_tdata[0]_INST_0_i_7_n_0\,
      S(0) => \m_axis_sum_tdata[0]_INST_0_i_8_n_0\
    );
\m_axis_sum_tdata[0]_INST_0_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => s_axis_a_tdata(7),
      I1 => s_axis_b_tdata(7),
      O => \m_axis_sum_tdata[0]_INST_0_i_1_n_0\
    );
\m_axis_sum_tdata[0]_INST_0_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => s_axis_a_tdata(6),
      I1 => s_axis_b_tdata(6),
      O => \m_axis_sum_tdata[0]_INST_0_i_2_n_0\
    );
\m_axis_sum_tdata[0]_INST_0_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => s_axis_a_tdata(5),
      I1 => s_axis_b_tdata(5),
      O => \m_axis_sum_tdata[0]_INST_0_i_3_n_0\
    );
\m_axis_sum_tdata[0]_INST_0_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => s_axis_a_tdata(4),
      I1 => s_axis_b_tdata(4),
      O => \m_axis_sum_tdata[0]_INST_0_i_4_n_0\
    );
\m_axis_sum_tdata[0]_INST_0_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => s_axis_a_tdata(3),
      I1 => s_axis_b_tdata(3),
      O => \m_axis_sum_tdata[0]_INST_0_i_5_n_0\
    );
\m_axis_sum_tdata[0]_INST_0_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => s_axis_a_tdata(2),
      I1 => s_axis_b_tdata(2),
      O => \m_axis_sum_tdata[0]_INST_0_i_6_n_0\
    );
\m_axis_sum_tdata[0]_INST_0_i_7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => s_axis_a_tdata(1),
      I1 => s_axis_b_tdata(1),
      O => \m_axis_sum_tdata[0]_INST_0_i_7_n_0\
    );
\m_axis_sum_tdata[0]_INST_0_i_8\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => s_axis_a_tdata(0),
      I1 => s_axis_b_tdata(0),
      O => \m_axis_sum_tdata[0]_INST_0_i_8_n_0\
    );
\m_axis_sum_tdata[16]_INST_0\: unisim.vcomponents.CARRY8
     port map (
      CI => \m_axis_sum_tdata[8]_INST_0_n_0\,
      CI_TOP => '0',
      CO(7) => \m_axis_sum_tdata[16]_INST_0_n_0\,
      CO(6) => \m_axis_sum_tdata[16]_INST_0_n_1\,
      CO(5) => \m_axis_sum_tdata[16]_INST_0_n_2\,
      CO(4) => \m_axis_sum_tdata[16]_INST_0_n_3\,
      CO(3) => \m_axis_sum_tdata[16]_INST_0_n_4\,
      CO(2) => \m_axis_sum_tdata[16]_INST_0_n_5\,
      CO(1) => \m_axis_sum_tdata[16]_INST_0_n_6\,
      CO(0) => \m_axis_sum_tdata[16]_INST_0_n_7\,
      DI(7 downto 0) => s_axis_a_tdata(23 downto 16),
      O(7 downto 0) => m_axis_sum_tdata(23 downto 16),
      S(7) => \m_axis_sum_tdata[16]_INST_0_i_1_n_0\,
      S(6) => \m_axis_sum_tdata[16]_INST_0_i_2_n_0\,
      S(5) => \m_axis_sum_tdata[16]_INST_0_i_3_n_0\,
      S(4) => \m_axis_sum_tdata[16]_INST_0_i_4_n_0\,
      S(3) => \m_axis_sum_tdata[16]_INST_0_i_5_n_0\,
      S(2) => \m_axis_sum_tdata[16]_INST_0_i_6_n_0\,
      S(1) => \m_axis_sum_tdata[16]_INST_0_i_7_n_0\,
      S(0) => \m_axis_sum_tdata[16]_INST_0_i_8_n_0\
    );
\m_axis_sum_tdata[16]_INST_0_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => s_axis_a_tdata(23),
      I1 => s_axis_b_tdata(23),
      O => \m_axis_sum_tdata[16]_INST_0_i_1_n_0\
    );
\m_axis_sum_tdata[16]_INST_0_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => s_axis_a_tdata(22),
      I1 => s_axis_b_tdata(22),
      O => \m_axis_sum_tdata[16]_INST_0_i_2_n_0\
    );
\m_axis_sum_tdata[16]_INST_0_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => s_axis_a_tdata(21),
      I1 => s_axis_b_tdata(21),
      O => \m_axis_sum_tdata[16]_INST_0_i_3_n_0\
    );
\m_axis_sum_tdata[16]_INST_0_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => s_axis_a_tdata(20),
      I1 => s_axis_b_tdata(20),
      O => \m_axis_sum_tdata[16]_INST_0_i_4_n_0\
    );
\m_axis_sum_tdata[16]_INST_0_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => s_axis_a_tdata(19),
      I1 => s_axis_b_tdata(19),
      O => \m_axis_sum_tdata[16]_INST_0_i_5_n_0\
    );
\m_axis_sum_tdata[16]_INST_0_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => s_axis_a_tdata(18),
      I1 => s_axis_b_tdata(18),
      O => \m_axis_sum_tdata[16]_INST_0_i_6_n_0\
    );
\m_axis_sum_tdata[16]_INST_0_i_7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => s_axis_a_tdata(17),
      I1 => s_axis_b_tdata(17),
      O => \m_axis_sum_tdata[16]_INST_0_i_7_n_0\
    );
\m_axis_sum_tdata[16]_INST_0_i_8\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => s_axis_a_tdata(16),
      I1 => s_axis_b_tdata(16),
      O => \m_axis_sum_tdata[16]_INST_0_i_8_n_0\
    );
\m_axis_sum_tdata[24]_INST_0\: unisim.vcomponents.CARRY8
     port map (
      CI => \m_axis_sum_tdata[16]_INST_0_n_0\,
      CI_TOP => '0',
      CO(7) => \NLW_m_axis_sum_tdata[24]_INST_0_CO_UNCONNECTED\(7),
      CO(6) => \m_axis_sum_tdata[24]_INST_0_n_1\,
      CO(5) => \m_axis_sum_tdata[24]_INST_0_n_2\,
      CO(4) => \m_axis_sum_tdata[24]_INST_0_n_3\,
      CO(3) => \m_axis_sum_tdata[24]_INST_0_n_4\,
      CO(2) => \m_axis_sum_tdata[24]_INST_0_n_5\,
      CO(1) => \m_axis_sum_tdata[24]_INST_0_n_6\,
      CO(0) => \m_axis_sum_tdata[24]_INST_0_n_7\,
      DI(7) => '0',
      DI(6 downto 0) => s_axis_a_tdata(30 downto 24),
      O(7 downto 0) => m_axis_sum_tdata(31 downto 24),
      S(7) => \m_axis_sum_tdata[24]_INST_0_i_1_n_0\,
      S(6) => \m_axis_sum_tdata[24]_INST_0_i_2_n_0\,
      S(5) => \m_axis_sum_tdata[24]_INST_0_i_3_n_0\,
      S(4) => \m_axis_sum_tdata[24]_INST_0_i_4_n_0\,
      S(3) => \m_axis_sum_tdata[24]_INST_0_i_5_n_0\,
      S(2) => \m_axis_sum_tdata[24]_INST_0_i_6_n_0\,
      S(1) => \m_axis_sum_tdata[24]_INST_0_i_7_n_0\,
      S(0) => \m_axis_sum_tdata[24]_INST_0_i_8_n_0\
    );
\m_axis_sum_tdata[24]_INST_0_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => s_axis_a_tdata(31),
      I1 => s_axis_b_tdata(31),
      O => \m_axis_sum_tdata[24]_INST_0_i_1_n_0\
    );
\m_axis_sum_tdata[24]_INST_0_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => s_axis_a_tdata(30),
      I1 => s_axis_b_tdata(30),
      O => \m_axis_sum_tdata[24]_INST_0_i_2_n_0\
    );
\m_axis_sum_tdata[24]_INST_0_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => s_axis_a_tdata(29),
      I1 => s_axis_b_tdata(29),
      O => \m_axis_sum_tdata[24]_INST_0_i_3_n_0\
    );
\m_axis_sum_tdata[24]_INST_0_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => s_axis_a_tdata(28),
      I1 => s_axis_b_tdata(28),
      O => \m_axis_sum_tdata[24]_INST_0_i_4_n_0\
    );
\m_axis_sum_tdata[24]_INST_0_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => s_axis_a_tdata(27),
      I1 => s_axis_b_tdata(27),
      O => \m_axis_sum_tdata[24]_INST_0_i_5_n_0\
    );
\m_axis_sum_tdata[24]_INST_0_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => s_axis_a_tdata(26),
      I1 => s_axis_b_tdata(26),
      O => \m_axis_sum_tdata[24]_INST_0_i_6_n_0\
    );
\m_axis_sum_tdata[24]_INST_0_i_7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => s_axis_a_tdata(25),
      I1 => s_axis_b_tdata(25),
      O => \m_axis_sum_tdata[24]_INST_0_i_7_n_0\
    );
\m_axis_sum_tdata[24]_INST_0_i_8\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => s_axis_a_tdata(24),
      I1 => s_axis_b_tdata(24),
      O => \m_axis_sum_tdata[24]_INST_0_i_8_n_0\
    );
\m_axis_sum_tdata[8]_INST_0\: unisim.vcomponents.CARRY8
     port map (
      CI => \m_axis_sum_tdata[0]_INST_0_n_0\,
      CI_TOP => '0',
      CO(7) => \m_axis_sum_tdata[8]_INST_0_n_0\,
      CO(6) => \m_axis_sum_tdata[8]_INST_0_n_1\,
      CO(5) => \m_axis_sum_tdata[8]_INST_0_n_2\,
      CO(4) => \m_axis_sum_tdata[8]_INST_0_n_3\,
      CO(3) => \m_axis_sum_tdata[8]_INST_0_n_4\,
      CO(2) => \m_axis_sum_tdata[8]_INST_0_n_5\,
      CO(1) => \m_axis_sum_tdata[8]_INST_0_n_6\,
      CO(0) => \m_axis_sum_tdata[8]_INST_0_n_7\,
      DI(7 downto 0) => s_axis_a_tdata(15 downto 8),
      O(7 downto 0) => m_axis_sum_tdata(15 downto 8),
      S(7) => \m_axis_sum_tdata[8]_INST_0_i_1_n_0\,
      S(6) => \m_axis_sum_tdata[8]_INST_0_i_2_n_0\,
      S(5) => \m_axis_sum_tdata[8]_INST_0_i_3_n_0\,
      S(4) => \m_axis_sum_tdata[8]_INST_0_i_4_n_0\,
      S(3) => \m_axis_sum_tdata[8]_INST_0_i_5_n_0\,
      S(2) => \m_axis_sum_tdata[8]_INST_0_i_6_n_0\,
      S(1) => \m_axis_sum_tdata[8]_INST_0_i_7_n_0\,
      S(0) => \m_axis_sum_tdata[8]_INST_0_i_8_n_0\
    );
\m_axis_sum_tdata[8]_INST_0_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => s_axis_a_tdata(15),
      I1 => s_axis_b_tdata(15),
      O => \m_axis_sum_tdata[8]_INST_0_i_1_n_0\
    );
\m_axis_sum_tdata[8]_INST_0_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => s_axis_a_tdata(14),
      I1 => s_axis_b_tdata(14),
      O => \m_axis_sum_tdata[8]_INST_0_i_2_n_0\
    );
\m_axis_sum_tdata[8]_INST_0_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => s_axis_a_tdata(13),
      I1 => s_axis_b_tdata(13),
      O => \m_axis_sum_tdata[8]_INST_0_i_3_n_0\
    );
\m_axis_sum_tdata[8]_INST_0_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => s_axis_a_tdata(12),
      I1 => s_axis_b_tdata(12),
      O => \m_axis_sum_tdata[8]_INST_0_i_4_n_0\
    );
\m_axis_sum_tdata[8]_INST_0_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => s_axis_a_tdata(11),
      I1 => s_axis_b_tdata(11),
      O => \m_axis_sum_tdata[8]_INST_0_i_5_n_0\
    );
\m_axis_sum_tdata[8]_INST_0_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => s_axis_a_tdata(10),
      I1 => s_axis_b_tdata(10),
      O => \m_axis_sum_tdata[8]_INST_0_i_6_n_0\
    );
\m_axis_sum_tdata[8]_INST_0_i_7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => s_axis_a_tdata(9),
      I1 => s_axis_b_tdata(9),
      O => \m_axis_sum_tdata[8]_INST_0_i_7_n_0\
    );
\m_axis_sum_tdata[8]_INST_0_i_8\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => s_axis_a_tdata(8),
      I1 => s_axis_b_tdata(8),
      O => \m_axis_sum_tdata[8]_INST_0_i_8_n_0\
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  port (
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
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "design_1_axis_adder_0_0,axis_adder,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "module_ref";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "axis_adder,Vivado 2020.1";
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  signal \^s_axis_a_tkeep\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \^s_axis_a_tlast\ : STD_LOGIC;
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of aclk : signal is "xilinx.com:signal:clock:1.0 aclk CLK";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of aclk : signal is "XIL_INTERFACENAME aclk, ASSOCIATED_BUSIF m_axis_sum:s_axis_a:s_axis_b, ASSOCIATED_RESET aresetn, FREQ_HZ 99999001, FREQ_TOLERANCE_HZ 0, PHASE 0.000, CLK_DOMAIN design_1_zynq_ultra_ps_e_0_0_pl_clk0, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of aresetn : signal is "xilinx.com:signal:reset:1.0 aresetn RST";
  attribute X_INTERFACE_PARAMETER of aresetn : signal is "XIL_INTERFACENAME aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of m_axis_sum_tlast : signal is "xilinx.com:interface:axis:1.0 m_axis_sum TLAST";
  attribute X_INTERFACE_INFO of m_axis_sum_tready : signal is "xilinx.com:interface:axis:1.0 m_axis_sum TREADY";
  attribute X_INTERFACE_PARAMETER of m_axis_sum_tready : signal is "XIL_INTERFACENAME m_axis_sum, TDATA_NUM_BYTES 4, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 1, HAS_TLAST 1, FREQ_HZ 99999001, PHASE 0.000, CLK_DOMAIN design_1_zynq_ultra_ps_e_0_0_pl_clk0, LAYERED_METADATA undef, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of m_axis_sum_tvalid : signal is "xilinx.com:interface:axis:1.0 m_axis_sum TVALID";
  attribute X_INTERFACE_INFO of s_axis_a_tlast : signal is "xilinx.com:interface:axis:1.0 s_axis_a TLAST";
  attribute X_INTERFACE_INFO of s_axis_a_tready : signal is "xilinx.com:interface:axis:1.0 s_axis_a TREADY";
  attribute X_INTERFACE_PARAMETER of s_axis_a_tready : signal is "XIL_INTERFACENAME s_axis_a, TDATA_NUM_BYTES 4, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 1, HAS_TLAST 1, FREQ_HZ 99999001, PHASE 0.000, CLK_DOMAIN design_1_zynq_ultra_ps_e_0_0_pl_clk0, LAYERED_METADATA undef, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s_axis_a_tvalid : signal is "xilinx.com:interface:axis:1.0 s_axis_a TVALID";
  attribute X_INTERFACE_INFO of s_axis_b_tlast : signal is "xilinx.com:interface:axis:1.0 s_axis_b TLAST";
  attribute X_INTERFACE_INFO of s_axis_b_tready : signal is "xilinx.com:interface:axis:1.0 s_axis_b TREADY";
  attribute X_INTERFACE_PARAMETER of s_axis_b_tready : signal is "XIL_INTERFACENAME s_axis_b, TDATA_NUM_BYTES 4, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 1, HAS_TLAST 1, FREQ_HZ 99999001, PHASE 0.000, CLK_DOMAIN design_1_zynq_ultra_ps_e_0_0_pl_clk0, LAYERED_METADATA undef, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s_axis_b_tvalid : signal is "xilinx.com:interface:axis:1.0 s_axis_b TVALID";
  attribute X_INTERFACE_INFO of m_axis_sum_tdata : signal is "xilinx.com:interface:axis:1.0 m_axis_sum TDATA";
  attribute X_INTERFACE_INFO of m_axis_sum_tkeep : signal is "xilinx.com:interface:axis:1.0 m_axis_sum TKEEP";
  attribute X_INTERFACE_INFO of s_axis_a_tdata : signal is "xilinx.com:interface:axis:1.0 s_axis_a TDATA";
  attribute X_INTERFACE_INFO of s_axis_a_tkeep : signal is "xilinx.com:interface:axis:1.0 s_axis_a TKEEP";
  attribute X_INTERFACE_INFO of s_axis_b_tdata : signal is "xilinx.com:interface:axis:1.0 s_axis_b TDATA";
  attribute X_INTERFACE_INFO of s_axis_b_tkeep : signal is "xilinx.com:interface:axis:1.0 s_axis_b TKEEP";
begin
  \^s_axis_a_tkeep\(3 downto 0) <= s_axis_a_tkeep(3 downto 0);
  \^s_axis_a_tlast\ <= s_axis_a_tlast;
  m_axis_sum_tkeep(3 downto 0) <= \^s_axis_a_tkeep\(3 downto 0);
  m_axis_sum_tlast <= \^s_axis_a_tlast\;
inst: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_axis_adder
     port map (
      m_axis_sum_tdata(31 downto 0) => m_axis_sum_tdata(31 downto 0),
      s_axis_a_tdata(31 downto 0) => s_axis_a_tdata(31 downto 0),
      s_axis_b_tdata(31 downto 0) => s_axis_b_tdata(31 downto 0)
    );
m_axis_sum_tvalid_INST_0: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => s_axis_a_tvalid,
      I1 => s_axis_b_tvalid,
      O => m_axis_sum_tvalid
    );
s_axis_a_tready_INST_0: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => m_axis_sum_tready,
      I1 => s_axis_b_tvalid,
      O => s_axis_a_tready
    );
s_axis_b_tready_INST_0: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => m_axis_sum_tready,
      I1 => s_axis_a_tvalid,
      O => s_axis_b_tready
    );
end STRUCTURE;
