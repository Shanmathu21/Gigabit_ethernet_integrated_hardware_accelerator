`timescale 1ns / 1ps

module axis_adder #(
    parameter DATA_WIDTH = 32
)(
    input  wire                  aclk,
    input  wire                  aresetn,

    // --- Input A (From DMA 0) ---
    input  wire [DATA_WIDTH-1:0] s_axis_a_tdata,
    input  wire [3:0]            s_axis_a_tkeep,
    input  wire                  s_axis_a_tlast,
    input  wire                  s_axis_a_tvalid,
    output wire                  s_axis_a_tready,

    // --- Input B (From DMA 1) ---
    input  wire [DATA_WIDTH-1:0] s_axis_b_tdata,
    input  wire [3:0]            s_axis_b_tkeep,
    input  wire                  s_axis_b_tlast,
    input  wire                  s_axis_b_tvalid,
    output wire                  s_axis_b_tready,

    // --- Output Sum (To DMA 0 S2MM) ---
    output wire [DATA_WIDTH-1:0] m_axis_sum_tdata,
    output wire [3:0]            m_axis_sum_tkeep,
    output wire                  m_axis_sum_tlast,
    output wire                  m_axis_sum_tvalid,
    input  wire                  m_axis_sum_tready
);

    // LOGIC: Handshake only happens when A, B, and Output are ALL ready.
    // This forces the two streams to stay synchronized.
    
    // Output Valid = A valid AND B valid
    assign m_axis_sum_tvalid = s_axis_a_tvalid & s_axis_b_tvalid;

    // Input A Ready = Output Ready AND B Valid
    assign s_axis_a_tready   = m_axis_sum_tready & s_axis_b_tvalid;

    // Input B Ready = Output Ready AND A Valid
    assign s_axis_b_tready   = m_axis_sum_tready & s_axis_a_tvalid;

    // The Addition
    assign m_axis_sum_tdata  = s_axis_a_tdata + s_axis_b_tdata;

    // Pass signals (Take TLAST from Stream A to end the packet)
    assign m_axis_sum_tlast  = s_axis_a_tlast;
    assign m_axis_sum_tkeep  = s_axis_a_tkeep;

endmodule