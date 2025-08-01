`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12.07.2025 09:28:44
// Design Name: 
// Module Name: stage10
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


//-------------------------- stage 10 ------------------

module fft1024_stage10 (
    input  wire [16*1024-1:0] x10_real_flat,
    input  wire [16*1024-1:0] x10_imag_flat,

    input  wire [16*512-1:0] W10_real_flat, // 512 twiddles
    input  wire [16*512-1:0] W10_imag_flat,

    output wire [16*1024-1:0] y10_real_flat,
    output wire [16*1024-1:0] y10_imag_flat
);

    // Internal unpacked arrays
    wire signed [15:0] x10_real[0:1023];
    wire signed [15:0] x10_imag[0:1023];
    wire signed [15:0] y10_real[0:1023];
    wire signed [15:0] y10_imag[0:1023];
    wire signed [15:0] W10_real[0:511];
    wire signed [15:0] W10_imag[0:511];

    // Unpack inputs
    genvar k;
    generate
        for (k = 0; k < 1024; k = k + 1) begin : unpack_inputs
            assign x10_real[k] = x10_real_flat[16*k +: 16];
            assign x10_imag[k] = x10_imag_flat[16*k +: 16];
        end
    endgenerate

    // Unpack twiddles
    genvar tw;
    generate
        for (tw = 0; tw < 512; tw = tw + 1) begin : unpack_twiddles
            assign W10_real[tw] = W10_real_flat[16*tw +: 16];
            assign W10_imag[tw] = W10_imag_flat[16*tw +: 16];
        end
    endgenerate

    // Pack outputs
    genvar j;
    generate
        for (j = 0; j < 1024; j = j + 1) begin : pack_outputs
            assign y10_real_flat[16*j +: 16] = y10_real[j];
            assign y10_imag_flat[16*j +: 16] = y10_imag[j];
        end
    endgenerate

    // Stage 10 processing: radix-2 butterflies inside 1024-point groups
    genvar  l;
    generate
       
            for (l = 0; l < 512; l = l + 1) begin : stage10_butterfly
                radix_2_bfly #(.WIDTH(16)) bfly (
                    .x0_real(x10_real[l]),
                    .x0_imag(x10_imag[l]),
                    .x1_real(x10_real[l + 512]),
                    .x1_imag(x10_imag[l + 512]),
                    .W_real(W10_real[l]),
                    .W_imag(W10_imag[l]),
                    .X0_real(y10_real[l]),
                    .X0_imag(y10_imag[l]),
                    .X1_real(y10_real[l + 512]),
                    .X1_imag(y10_imag[l + 512])
                );
            end
        
    endgenerate
    
    

endmodule
