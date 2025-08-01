`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12.07.2025 08:30:38
// Design Name: 
// Module Name: stage3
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

//------------------ stage3 -----------------


module fft1024_stage3 (
    input  wire [16*1024-1:0] x3_real_flat,
    input  wire [16*1024-1:0] x3_imag_flat,

    input  wire [16*4-1:0] W3_real_flat, // 4 twiddles
    input  wire [16*4-1:0] W3_imag_flat,

    output wire [16*1024-1:0] y3_real_flat,
    output wire [16*1024-1:0] y3_imag_flat
);

    // Internal unpacked arrays
    wire signed [15:0] x3_real[0:1023];
    wire signed [15:0] x3_imag[0:1023];
    wire signed [15:0] y3_real[0:1023];
    wire signed [15:0] y3_imag[0:1023];
    wire signed [15:0] W3_real[0:3];
    wire signed [15:0] W3_imag[0:3];

    // Unpack inputs
    genvar k;
    generate
        for (k = 0; k < 1024; k = k + 1) begin : unpack_inputs
            assign x3_real[k] = x3_real_flat[16*k +: 16];
            assign x3_imag[k] = x3_imag_flat[16*k +: 16];
        end
    endgenerate

    // Unpack twiddles
    genvar tw;
    generate
        for (tw = 0; tw < 4; tw = tw + 1) begin : unpack_twiddles
            assign W3_real[tw] = W3_real_flat[16*tw +: 16];
            assign W3_imag[tw] = W3_imag_flat[16*tw +: 16];
        end
    endgenerate

    // Pack outputs
    genvar j;
    generate
        for (j = 0; j < 1024; j = j + 1) begin : pack_outputs
            assign y3_real_flat[16*j +: 16] = y3_real[j];
            assign y3_imag_flat[16*j +: 16] = y3_imag[j];
        end
    endgenerate

    // Stage 3 processing: radix-2 butterflies inside 8-point groups
    genvar i, l;
    generate
        for (i = 0; i < 1024; i = i + 8) begin : stage3_group
            for (l = 0; l < 4; l = l + 1) begin : stage3_butterfly
                radix_2_bfly #(.WIDTH(16)) bfly (
                    .x0_real(x3_real[i + l]),
                    .x0_imag(x3_imag[i + l]),
                    .x1_real(x3_real[i + l + 4]),
                    .x1_imag(x3_imag[i + l + 4]),
                    .W_real(W3_real[l]),
                    .W_imag(W3_imag[l]),
                    .X0_real(y3_real[i + l]),
                    .X0_imag(y3_imag[i + l]),
                    .X1_real(y3_real[i + l + 4]),
                    .X1_imag(y3_imag[i + l + 4])
                );
            end
        end
    endgenerate

endmodule
