`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12.07.2025 09:27:51
// Design Name: 
// Module Name: stage8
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


//-------------------------- stage 8 ------------------

module fft1024_stage8 (
    input  wire [16*1024-1:0] x8_real_flat,
    input  wire [16*1024-1:0] x8_imag_flat,

    input  wire [16*128-1:0] W8_real_flat, // 128 twiddles
    input  wire [16*128-1:0] W8_imag_flat,

    output wire [16*1024-1:0] y8_real_flat,
    output wire [16*1024-1:0] y8_imag_flat
);

    // Internal unpacked arrays
    wire signed [15:0] x8_real[0:1023];
    wire signed [15:0] x8_imag[0:1023];
    wire signed [15:0] y8_real[0:1023];
    wire signed [15:0] y8_imag[0:1023];
    wire signed [15:0] W8_real[0:127];
    wire signed [15:0] W8_imag[0:127];

    // Unpack inputs
    genvar k;
    generate
        for (k = 0; k < 1024; k = k + 1) begin : unpack_inputs
            assign x8_real[k] = x8_real_flat[16*k +: 16];
            assign x8_imag[k] = x8_imag_flat[16*k +: 16];
        end
    endgenerate

    // Unpack twiddles
    genvar tw;
    generate
        for (tw = 0; tw < 128; tw = tw + 1) begin : unpack_twiddles
            assign W8_real[tw] = W8_real_flat[16*tw +: 16];
            assign W8_imag[tw] = W8_imag_flat[16*tw +: 16];
        end
    endgenerate

    // Pack outputs
    genvar j;
    generate
        for (j = 0; j < 1024; j = j + 1) begin : pack_outputs
            assign y8_real_flat[16*j +: 16] = y8_real[j];
            assign y8_imag_flat[16*j +: 16] = y8_imag[j];
        end
    endgenerate

    // Stage 8 processing: radix-2 butterflies inside 256-point groups
    genvar i, l;
    generate
        for (i = 0; i < 1024; i = i + 256) begin : stage8_group
            for (l = 0; l < 128; l = l + 1) begin : stage8_butterfly
                radix_2_bfly #(.WIDTH(16)) bfly (
                    .x0_real(x8_real[i+l]),
                    .x0_imag(x8_imag[i+l]),
                    .x1_real(x8_real[i+l + 128]),
                    .x1_imag(x8_imag[i+l + 128]),
                    .W_real(W8_real[l]),
                    .W_imag(W8_imag[l]),
                    .X0_real(y8_real[i+l]),
                    .X0_imag(y8_imag[i+l]),
                    .X1_real(y8_real[i+l + 128]),
                    .X1_imag(y8_imag[i+l + 128])
                );
            end
        end
    endgenerate
    
    

endmodule
