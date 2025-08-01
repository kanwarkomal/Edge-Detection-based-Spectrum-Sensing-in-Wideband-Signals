`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11.07.2025 14:28:10
// Design Name: 
// Module Name: stage2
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


//-------------------------- stage 2 ----------------------------
   
   
    module fft1024_stage2 (
        input  wire [16*1024-1:0] x2_real_flat,
        input  wire [16*1024-1:0] x2_imag_flat,
        
        input  wire [16*2-1:0] W2_real_flat, 
        input  wire [16*2-1:0] W2_imag_flat,  
    
        output wire [16*1024-1:0] y2_real_flat,
        output wire [16*1024-1:0] y2_imag_flat
    );
    
        // Internal unpacked arrays
        wire signed [15:0] x2_real[0:1023];
        wire signed [15:0] x2_imag[0:1023];
    
        wire signed [15:0] y2_real[0:1023];
        wire signed [15:0] y2_imag[0:1023];
        
        wire signed [15:0] W2_real[0:1];
        wire signed [15:0] W2_imag[0:1];
    
    
    // Unpack inputs 
        genvar k;
    generate
        for (k = 0; k < 1024; k = k + 1) begin : unpack_inputs
            assign x2_real[k] = x2_real_flat[16*k +: 16];
            assign x2_imag[k] = x2_imag_flat[16*k +: 16];
        end
    endgenerate
    
    // Unpack twiddles
    genvar tw;
    generate
        for (tw = 0; tw < 2; tw = tw + 1) begin : unpack_twiddles
            assign W2_real[tw] = W2_real_flat[16*tw +: 16];
            assign W2_imag[tw] = W2_imag_flat[16*tw +: 16];
        end
    endgenerate
    
    // Pack outputs back to flat
    genvar j;
    generate
        for (j = 0; j < 1024; j = j + 1) begin : pack_outputs
            assign y2_real_flat[16*j +: 16] = y2_real[j];
            assign y2_imag_flat[16*j +: 16] = y2_imag[j];
        end
    endgenerate
    
    
     // Stage 2 processing: radix-2 butterflies inside 4-point groups
    
    genvar i, l;
    generate
        for (i = 0; i < 1024; i = i + 4) begin : stage2_group
            for (l = 0; l < 2; l = l + 1) begin : stage2_butterfly
                radix_2_bfly #(.WIDTH(16)) bfly (
                    .x0_real(x2_real[i + l]),
                    .x0_imag(x2_imag[i + l]),
                    .x1_real(x2_real[i + l + 2]),
                    .x1_imag(x2_imag[i + l + 2]),
                    .W_real(W2_real[l]),
                    .W_imag(W2_imag[l]),
                    .X0_real(y2_real[i + l]),
                    .X0_imag(y2_imag[i + l]),
                    .X1_real(y2_real[i + l + 2]),
                    .X1_imag(y2_imag[i + l + 2])
                );
            end
        end
    endgenerate
    
    
  endmodule 
