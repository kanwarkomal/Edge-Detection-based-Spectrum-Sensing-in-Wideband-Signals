`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12.07.2025 09:20:27
// Design Name: 
// Module Name: stage6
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


//-------------------------- stage 6 ------------------

module fft256_stage6_q8_8 (
    input  wire [16*1024-1:0] x6_real_flat,
    input  wire [16*1024-1:0] x6_imag_flat,

    input  wire [16*32-1:0] W6_real_flat, // 32 twiddles
    input  wire [16*32-1:0] W6_imag_flat,

    output wire [16*1024-1:0] y6_real_flat,
    output wire [16*1024-1:0] y6_imag_flat
);

    // Internal unpacked arrays
    wire signed [15:0] x6_real[0:1023];
    wire signed [15:0] x6_imag[0:1023];
    wire signed [15:0] y6_real[0:1023];
    wire signed [15:0] y6_imag[0:1023];
    wire signed [15:0] W6_real[0:31];
    wire signed [15:0] W6_imag[0:31];

    // Unpack inputs
    genvar k;
    generate
        for (k = 0; k < 1024; k = k + 1) begin : unpack_inputs
            assign x6_real[k] = x6_real_flat[16*k +: 16];
            assign x6_imag[k] = x6_imag_flat[16*k +: 16];
        end
    endgenerate

    // Unpack twiddles
    genvar tw;
    generate
        for (tw = 0; tw < 32; tw = tw + 1) begin : unpack_twiddles
            assign W6_real[tw] = W6_real_flat[16*tw +: 16];
            assign W6_imag[tw] = W6_imag_flat[16*tw +: 16];
        end
    endgenerate

    // Pack outputs
    genvar j;
    generate
        for (j = 0; j < 1024; j = j + 1) begin : pack_outputs
            assign y6_real_flat[16*j +: 16] = y6_real[j];
            assign y6_imag_flat[16*j +: 16] = y6_imag[j];
        end
    endgenerate

    // Stage 6 processing: radix-2 butterflies inside 64-point groups
    genvar i, l;
    generate
        for (i = 0; i < 1024; i = i + 64) begin : stage6_group
            for (l = 0; l < 32; l = l + 1) begin : stage6_butterfly
                 radix_2_bfly #(.WIDTH(16)) bfly (
                    .x0_real(x6_real[i + l]),
                    .x0_imag(x6_imag[i + l]),
                    .x1_real(x6_real[i + l + 32]),
                    .x1_imag(x6_imag[i + l + 32]),
                    .W_real(W6_real[l]),
                    .W_imag(W6_imag[l]),
                    .X0_real(y6_real[i + l]),
                    .X0_imag(y6_imag[i + l]),
                    .X1_real(y6_real[i + l + 32]),
                    .X1_imag(y6_imag[i + l + 32])
                );
            end
        end
    endgenerate

endmodule
