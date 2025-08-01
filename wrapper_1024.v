`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10.07.2025 06:24:28
// Design Name: 
// Module Name: wrapper_1024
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


`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03.07.2025 16:54:28
// Design Name: 
// Module Name: fft256_wrapper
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


module fft1024_wrapper (
    input  wire [16*1024-1:0] x_real_flat,
    input  wire [16*1024-1:0] x_imag_flat,

    input  wire [16*1-1:0] W1_real, W1_imag,       // 1 twiddle
    input  wire [16*2-1:0] W2_real, W2_imag,       // 2 twiddles
    input  wire [16*4-1:0] W3_real, W3_imag,       // 4 twiddles
    input  wire [16*8-1:0] W4_real, W4_imag,       // ...
    input  wire [16*16-1:0] W5_real, W5_imag,
    input  wire [16*32-1:0] W6_real, W6_imag,
    input  wire [16*64-1:0] W7_real, W7_imag,
    input  wire [16*128-1:0] W8_real, W8_imag,
    input  wire [16*256-1:0] W9_real, W9_imag,
    input  wire [16*512-1:0] W10_real, W10_imag,
    
    output wire [16*1024:0] y1_real_flat,
    output wire [16*1024:0] y1_imag_flat,
    output wire [16*1024:0] y2_real_flat,
    output wire [16*1024:0] y2_imag_flat,
    output wire [16*1024:0] y3_real_flat,
    output wire [16*1024:0] y3_imag_flat,
    output wire [16*1024:0] y4_real_flat,
    output wire [16*1024:0] y4_imag_flat,
    output wire [16*1024:0] y5_real_flat,
    output wire [16*1024:0] y5_imag_flat,
    output wire [16*1024:0] y6_real_flat,
    output wire [16*1024:0] y6_imag_flat,
    output wire [16*1024:0] y7_real_flat,
    output wire [16*1024:0] y7_imag_flat,
    output wire [16*1024:0] y8_real_flat,
    output wire [16*1024:0] y8_imag_flat,
    output wire [16*1024:0] y9_real_flat,
    output wire [16*1024:0] y9_imag_flat,

    output wire [16*1024-1:0] y_real_flat,
    output wire [16*1024-1:0] y_imag_flat
);

    wire [16*1024-1:0] stage1_y_real, stage1_y_imag;
    wire [16*1024-1:0] stage2_y_real, stage2_y_imag;
    wire [16*1024-1:0] stage3_y_real, stage3_y_imag;
    wire [16*1024-1:0] stage4_y_real, stage4_y_imag;
    wire [16*1024-1:0] stage5_y_real, stage5_y_imag;
    wire [16*1024-1:0] stage6_y_real, stage6_y_imag;
    wire [16*1024-1:0] stage7_y_real, stage7_y_imag;
    wire [16*1024-1:0] stage8_y_real, stage8_y_imag;
    wire [16*1024-1:0] stage9_y_real, stage9_y_imag;

    // Stage 1
    fft1024_stage1 stage1 (
        .x_real_flat(x_real_flat),
        .x_imag_flat(x_imag_flat),
        .W1_real(W1_real), .W1_imag(W1_imag),
        .y_real_flat(stage1_y_real),
        .y_imag_flat(stage1_y_imag)
    );
    
    assign y1_real_flat = stage1_y_real;
    assign y1_imag_flat = stage1_y_imag;
 

    // Stage 2
    fft1024_stage2 stage2 (
        .x2_real_flat(stage1_y_real),
        .x2_imag_flat(stage1_y_imag),
        .W2_real_flat(W2_real), .W2_imag_flat(W2_imag),
        .y2_real_flat(stage2_y_real),
        .y2_imag_flat(stage2_y_imag)
    );
    
    assign y2_real_flat = stage2_y_real;
    assign y2_imag_flat = stage2_y_imag;

    // Stage 3
    fft1024_stage3 stage3 (
        .x3_real_flat(stage2_y_real),
        .x3_imag_flat(stage2_y_imag),
        .W3_real_flat(W3_real), .W3_imag_flat(W3_imag),
        .y3_real_flat(stage3_y_real),
        .y3_imag_flat(stage3_y_imag)
    );
    
    assign y3_real_flat = stage3_y_real;
    assign y3_imag_flat = stage3_y_imag;

    // Stage 4
    fft1024_stage4 stage4 (
        .x4_real_flat(stage3_y_real),
        .x4_imag_flat(stage3_y_imag),
        .W4_real_flat(W4_real), .W4_imag_flat(W4_imag),
        .y4_real_flat(stage4_y_real),
        .y4_imag_flat(stage4_y_imag)
    );
    
    assign y4_real_flat = stage4_y_real;
    assign y4_imag_flat = stage4_y_imag;

    // Stage 5
    fft1024_stage5 stage5 (
        .x5_real_flat(stage4_y_real),
        .x5_imag_flat(stage4_y_imag),
        .W5_real_flat(W5_real), .W5_imag_flat(W5_imag),
        .y5_real_flat(stage5_y_real),
        .y5_imag_flat(stage5_y_imag)
    );
    
    assign y5_real_flat = stage5_y_real;
    assign y5_imag_flat = stage5_y_imag;

    // Stage 6
    fft1024_stage6 stage6 (
        .x6_real_flat(stage5_y_real),
        .x6_imag_flat(stage5_y_imag),
        .W6_real_flat(W6_real), .W6_imag_flat(W6_imag),
        .y6_real_flat(stage6_y_real),
        .y6_imag_flat(stage6_y_imag)
    );
    
    assign y6_real_flat = stage6_y_real;
    assign y6_imag_flat = stage6_y_imag;

    // Stage 7
    fft1024_stage7 stage7 (
        .x7_real_flat(stage6_y_real),
        .x7_imag_flat(stage6_y_imag),
        .W7_real_flat(W7_real), .W7_imag_flat(W7_imag),
        .y7_real_flat(stage7_y_real),
        .y7_imag_flat(stage7_y_imag)
    );
    
    assign y7_real_flat = stage7_y_real;
    assign y7_imag_flat = stage7_y_imag;

    // Stage 8
    fft1024_stage8 stage8 (
        .x8_real_flat(stage7_y_real),
        .x8_imag_flat(stage7_y_imag),
        .W8_real_flat(W8_real), .W8_imag_flat(W8_imag),
        .y8_real_flat(stage8_y_real),
        .y8_imag_flat(stage8_y_imag)
    );
    
    assign y8_real_flat = stage8_y_real;
    assign y8_imag_flat = stage8_y_imag;
    
    // Stage 9
    fft1024_stage9 stage9 (
        .x9_real_flat(stage8_y_real),
        .x9_imag_flat(stage8_y_imag),
        .W9_real_flat(W9_real), .W9_imag_flat(W9_imag),
        .y9_real_flat(stage9_y_real),
        .y9_imag_flat(stage9_y_imag)
    );
    assign y9_real_flat = stage9_y_real;
    assign y9_imag_flat = stage9_y_imag;
    
    // Stage 10
    fft1024_stage10 stage10 (
        .x10_real_flat(stage9_y_real),
        .x10_imag_flat(stage9_y_imag),
        .W10_real_flat(W10_real), .W10_imag_flat(W10_imag),
        .y10_real_flat(y_real_flat),
        .y10_imag_flat(y_imag_flat)
    );

endmodule



