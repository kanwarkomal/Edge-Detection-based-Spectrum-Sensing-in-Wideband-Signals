`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12.07.2025 08:59:58
// Design Name: 
// Module Name: stage4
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


//-------------------------- stage 4 ------------------

module fft1024_stage4 (
    input  wire [16*1024-1:0] x4_real_flat,
    input  wire [16*1024-1:0] x4_imag_flat,

    input  wire [16*8-1:0] W4_real_flat, // 8 twiddles
    input  wire [16*8-1:0] W4_imag_flat,

    output wire [16*1024-1:0] y4_real_flat,
    output wire [16*1024-1:0] y4_imag_flat
);

    // Internal unpacked arrays
    wire signed [15:0] x4_real[0:1023];
    wire signed [15:0] x4_imag[0:1023];
    wire signed [15:0] y4_real[0:1023];
    wire signed [15:0] y4_imag[0:1023];
    wire signed [15:0] W4_real[0:7];
    wire signed [15:0] W4_imag[0:7];

    // Unpack inputs
    genvar k;
    generate
        for (k = 0; k < 1024; k = k + 1) begin : unpack_inputs
            assign x4_real[k] = x4_real_flat[16*k +: 16];
            assign x4_imag[k] = x4_imag_flat[16*k +: 16];
        end
    endgenerate

    // Unpack twiddles
    genvar tw;
    generate
        for (tw = 0; tw < 8; tw = tw + 1) begin : unpack_twiddles
            assign W4_real[tw] = W4_real_flat[16*tw +: 16];
            assign W4_imag[tw] = W4_imag_flat[16*tw +: 16];
        end
    endgenerate

    // Pack outputs
    genvar j;
    generate
        for (j = 0; j < 1024; j = j + 1) begin : pack_outputs
            assign y4_real_flat[16*j +: 16] = y4_real[j];
            assign y4_imag_flat[16*j +: 16] = y4_imag[j];
        end
    endgenerate

    // Stage 4 processing: radix-2 butterflies inside 16-point groups
    genvar i, l;
    generate
        for (i = 0; i < 1024; i = i + 16) begin : stage4_group
            for (l = 0; l < 8; l = l + 1) begin : stage4_butterfly
                radix_2_bfly #(.WIDTH(16)) bfly (
                    .x0_real(x4_real[i + l]),
                    .x0_imag(x4_imag[i + l]),
                    .x1_real(x4_real[i + l + 8]),
                    .x1_imag(x4_imag[i + l + 8]),
                    .W_real(W4_real[l]),
                    .W_imag(W4_imag[l]),
                    .X0_real(y4_real[i + l]),
                    .X0_imag(y4_imag[i + l]),
                    .X1_real(y4_real[i + l + 8]),
                    .X1_imag(y4_imag[i + l + 8])
                );
            end
        end
    endgenerate

endmodule
