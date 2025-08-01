`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10.07.2025 06:31:22
// Design Name: 
// Module Name: radix_2_bfly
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


//////////////----------- radix_2_bfly -----------



module radix_2_bfly #(parameter WIDTH = 16)(
    input  signed [WIDTH-1:0] x0_real, input signed [WIDTH-1:0] x0_imag,
    input  signed [WIDTH-1:0] x1_real, input signed [WIDTH-1:0] x1_imag,
    input  signed [WIDTH-1:0] W_real,  input signed [WIDTH-1:0] W_imag,

    output signed [WIDTH-1:0] X0_real, output signed [WIDTH-1:0] X0_imag,
    output signed [WIDTH-1:0] X1_real, output signed [WIDTH-1:0] X1_imag
);                                                                           // Q 8.8 floating input output

    // Intermediate Q16.16 results
    wire signed [2*WIDTH-1:0] mult_real_temp;
    wire signed [2*WIDTH-1:0] mult_imag_temp;
    

    // Complex multiplication: (x1_real + j x1_imag) * (W_real + j W_imag)
    assign mult_real_temp = (x1_real * W_real) - (x1_imag * W_imag);  // Q16.16
    assign mult_imag_temp = (x1_real * W_imag) + (x1_imag * W_real);  // Q16.16
    

    // Truncate Q16.16 to Q8.8 
    wire signed [WIDTH-1:0] mult_real = mult_real_temp[23:8];  // Bits [23:8] are the Q8.8 part
    wire signed [WIDTH-1:0] mult_imag = mult_imag_temp[23:8];
    

    // Final outputs (Q8.8): add/sub with x0 directly (same format)
    assign X0_real = x0_real + mult_real;
    assign X0_imag = x0_imag + mult_imag;

    assign X1_real = x0_real - mult_real;
    assign X1_imag = x0_imag - mult_imag;
    

endmodule
