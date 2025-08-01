`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12.07.2025 09:18:06
// Design Name: 
// Module Name: stage5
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


//-------------------------- stage 5 ------------------

module fft1024_stage5 (
    input  wire [16*1024-1:0] x5_real_flat,
    input  wire [16*1024-1:0] x5_imag_flat,

    input  wire [16*16-1:0] W5_real_flat, // 16 twiddles
    input  wire [16*16-1:0] W5_imag_flat,

    output wire [16*1024-1:0] y5_real_flat,
    output wire [16*1024-1:0] y5_imag_flat
);

    // Internal unpacked arrays
    wire signed [15:0] x5_real[0:1023];
    wire signed [15:0] x5_imag[0:1023];
    wire signed [15:0] y5_real[0:1023];
    wire signed [15:0] y5_imag[0:1023];
    wire signed [15:0] W5_real[0:15];
    wire signed [15:0] W5_imag[0:15];

    // Unpack inputs
    genvar k;
    generate
        for (k = 0; k < 1024; k = k + 1) begin : unpack_inputs
            assign x5_real[k] = x5_real_flat[16*k +: 16];
            assign x5_imag[k] = x5_imag_flat[16*k +: 16];
        end
    endgenerate

    // Unpack twiddles
    genvar tw;
    generate
        for (tw = 0; tw < 16; tw = tw + 1) begin : unpack_twiddles
            assign W5_real[tw] = W5_real_flat[16*tw +: 16];
            assign W5_imag[tw] = W5_imag_flat[16*tw +: 16];
        end
    endgenerate

    // Pack outputs
    genvar j;
    generate
        for (j = 0; j < 1024; j = j + 1) begin : pack_outputs
            assign y5_real_flat[16*j +: 16] = y5_real[j];
            assign y5_imag_flat[16*j +: 16] = y5_imag[j];
        end
    endgenerate

    // Stage 5 processing: radix-2 butterflies inside 32-point groups
    genvar i, l;
    generate
        for (i = 0; i < 1024; i = i + 32) begin : stage5_group
            for (l = 0; l < 16; l = l + 1) begin : stage5_butterfly
                radix_2_bfly #(.WIDTH(16)) bfly (
                    .x0_real(x5_real[i + l]),
                    .x0_imag(x5_imag[i + l]),
                    .x1_real(x5_real[i + l + 16]),
                    .x1_imag(x5_imag[i + l + 16]),
                    .W_real(W5_real[l]),
                    .W_imag(W5_imag[l]),
                    .X0_real(y5_real[i + l]),
                    .X0_imag(y5_imag[i + l]),
                    .X1_real(y5_real[i + l + 16]),
                    .X1_imag(y5_imag[i + l + 16])
                );
            end
        end
    endgenerate

endmodule

