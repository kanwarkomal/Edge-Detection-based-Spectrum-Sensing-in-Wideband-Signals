`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12.07.2025 09:28:22
// Design Name: 
// Module Name: stage9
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


//-------------------------- stage 9 ------------------

module fft1024_stage9 (
    input  wire [16*1024-1:0] x9_real_flat,
    input  wire [16*1024-1:0] x9_imag_flat,

    input  wire [16*256-1:0] W9_real_flat, // 256 twiddles
    input  wire [16*256-1:0] W9_imag_flat,

    output wire [16*1024-1:0] y9_real_flat,
    output wire [16*1024-1:0] y9_imag_flat
);

    // Internal unpacked arrays
    wire signed [15:0] x9_real[0:1023];
    wire signed [15:0] x9_imag[0:1023];
    wire signed [15:0] y9_real[0:1023];
    wire signed [15:0] y9_imag[0:1023];
    wire signed [15:0] W9_real[0:255];
    wire signed [15:0] W9_imag[0:255];

    // Unpack inputs
    genvar k;
    generate
        for (k = 0; k < 1024; k = k + 1) begin : unpack_inputs
            assign x9_real[k] = x9_real_flat[16*k +: 16];
            assign x9_imag[k] = x9_imag_flat[16*k +: 16];
        end
    endgenerate

    // Unpack twiddles
    genvar tw;
    generate
        for (tw = 0; tw < 256; tw = tw + 1) begin : unpack_twiddles
            assign W9_real[tw] = W9_real_flat[16*tw +: 16];
            assign W9_imag[tw] = W9_imag_flat[16*tw +: 16];
        end
    endgenerate

    // Pack outputs
    genvar j;
    generate
        for (j = 0; j < 1024; j = j + 1) begin : pack_outputs
            assign y9_real_flat[16*j +: 16] = y9_real[j];
            assign y9_imag_flat[16*j +: 16] = y9_imag[j];
        end
    endgenerate

    // Stage 9 processing: radix-2 butterflies inside 512-point groups
    genvar i, l;
    generate
        for (i = 0; i < 1024; i = i + 512) begin : stage9_group
            for (l = 0; l < 256; l = l + 1) begin : stage9_butterfly
                radix_2_bfly #(.WIDTH(16)) bfly (
                    .x0_real(x9_real[i+l]),
                    .x0_imag(x9_imag[i+l]),
                    .x1_real(x9_real[i+l + 256]),
                    .x1_imag(x9_imag[i+l + 256]),
                    .W_real(W9_real[l]),
                    .W_imag(W9_imag[l]),
                    .X0_real(y9_real[i+l]),
                    .X0_imag(y9_imag[i+l]),
                    .X1_real(y9_real[i+l + 256]),
                    .X1_imag(y9_imag[i+l + 256])
                );
            end
        end
    endgenerate
    
    

endmodule
