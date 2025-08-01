`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 14.07.2025 21:17:59
// Design Name: 
// Module Name: stage_seven
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


//-------------------------- stage 7 ------------------

module fft1024_stage7 (
    input  wire [16*1024-1:0] x7_real_flat,
    input  wire [16*1024-1:0] x7_imag_flat,

    input  wire [16*64-1:0] W7_real_flat, // 64 twiddles
    input  wire [16*64-1:0] W7_imag_flat,

    output wire [16*1024-1:0] y7_real_flat,
    output wire [16*1024-1:0] y7_imag_flat
);

    // Internal unpacked arrays
    wire signed [15:0] x7_real[0:1023];
    wire signed [15:0] x7_imag[0:1023];
    wire signed [15:0] y7_real[0:1023];
    wire signed [15:0] y7_imag[0:1023];
    wire signed [15:0] W7_real[0:63];
    wire signed [15:0] W7_imag[0:63];

    // Unpack inputs
    genvar k;
    generate
        for (k = 0; k < 1024; k = k + 1) begin : unpack_inputs
            assign x7_real[k] = x7_real_flat[16*k +: 16];
            assign x7_imag[k] = x7_imag_flat[16*k +: 16];
        end
    endgenerate

    // Unpack twiddles
    genvar tw;
    generate
        for (tw = 0; tw < 64; tw = tw + 1) begin : unpack_twiddles
            assign W7_real[tw] = W7_real_flat[16*tw +: 16];
            assign W7_imag[tw] = W7_imag_flat[16*tw +: 16];
        end
    endgenerate

    // Pack outputs
    genvar j;
    generate
        for (j = 0; j < 1024; j = j + 1) begin : pack_outputs
            assign y7_real_flat[16*j +: 16] = y7_real[j];
            assign y7_imag_flat[16*j +: 16] = y7_imag[j];
        end
    endgenerate

    // Stage 7 processing: radix-2 butterflies inside 128-point groups
    genvar i, l;
    generate
        for (i = 0; i < 1024; i = i + 128) begin : stage7_group
            for (l = 0; l < 64; l = l + 1) begin : stage7_butterfly
                radix_2_bfly #(.WIDTH(16)) bfly (
                    .x0_real(x7_real[i + l]),
                    .x0_imag(x7_imag[i + l]),
                    .x1_real(x7_real[i + l + 64]),
                    .x1_imag(x7_imag[i + l + 64]),
                    .W_real(W7_real[l]),
                    .W_imag(W7_imag[l]),
                    .X0_real(y7_real[i + l]),
                    .X0_imag(y7_imag[i + l]),
                    .X1_real(y7_real[i + l + 64]),
                    .X1_imag(y7_imag[i + l + 64])
                );
            end
        end
    endgenerate

endmodule
