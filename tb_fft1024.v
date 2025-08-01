`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 14.07.2025 21:52:33
// Design Name: 
// Module Name: tb_fft1024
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




module tb_fft1024_wrapper;

    reg  [16*1024-1:0] x_real_flat, x_imag_flat;
    
    wire [16*1024:0] y1_real_flat, y1_imag_flat;
    wire [16*1024:0] y2_real_flat, y2_imag_flat;
    wire [16*1024:0] y3_real_flat, y3_imag_flat;
    wire [16*1024:0] y4_real_flat, y4_imag_flat;
    wire [16*1024:0] y5_real_flat, y5_imag_flat;
    wire [16*1024:0] y6_real_flat, y6_imag_flat;
    wire [16*1024:0] y7_real_flat, y7_imag_flat;
    wire [16*1024:0] y8_real_flat, y8_imag_flat;
    wire [16*1024:0] y9_real_flat, y9_imag_flat;
    wire [16*1024-1:0] y_real_flat, y_imag_flat;

    // Twiddle factor wires
    reg [15:0] W_real [0:511];
    reg [15:0] W_imag [0:511];

    reg  [16*1-1:0]   W1_real, W1_imag;
    reg  [16*2-1:0]   W2_real, W2_imag;
    reg  [16*4-1:0]   W3_real, W3_imag;
    reg  [16*8-1:0]   W4_real, W4_imag;
    reg  [16*16-1:0]  W5_real, W5_imag;
    reg  [16*32-1:0]  W6_real, W6_imag;
    reg  [16*64-1:0]  W7_real, W7_imag;
    reg  [16*128-1:0] W8_real, W8_imag;
    reg  [16*256-1:0] W9_real, W9_imag;
    reg  [16*512-1:0] W10_real, W10_imag;

    integer i, seed = 42;

    // Instantiate wrapper
    fft1024_wrapper dut (
        .x_real_flat(x_real_flat),
        .x_imag_flat(x_imag_flat),

        .W1_real(W1_real),   .W1_imag(W1_imag),
        .W2_real(W2_real),   .W2_imag(W2_imag),
        .W3_real(W3_real),   .W3_imag(W3_imag),
        .W4_real(W4_real),   .W4_imag(W4_imag),
        .W5_real(W5_real),   .W5_imag(W5_imag),
        .W6_real(W6_real),   .W6_imag(W6_imag),
        .W7_real(W7_real),   .W7_imag(W7_imag),
        .W8_real(W8_real),   .W8_imag(W8_imag),
        .W9_real(W9_real),   .W9_imag(W9_imag),
        .W10_real(W10_real), .W10_imag(W10_imag),
        
        .y1_real_flat(y1_real_flat),
        .y1_imag_flat(y1_imag_flat),
        .y2_real_flat(y2_real_flat),
        .y2_imag_flat(y2_imag_flat),
        .y3_real_flat(y3_real_flat),
        .y3_imag_flat(y3_imag_flat),
        .y4_real_flat(y4_real_flat),
        .y4_imag_flat(y4_imag_flat),
        .y5_real_flat(y5_real_flat),
        .y5_imag_flat(y5_imag_flat),
        .y6_real_flat(y6_real_flat),
        .y6_imag_flat(y6_imag_flat),
        .y7_real_flat(y7_real_flat),
        .y7_imag_flat(y7_imag_flat),
        .y8_real_flat(y8_real_flat),
        .y8_imag_flat(y8_imag_flat),
        .y9_real_flat(y9_real_flat),
        .y9_imag_flat(y9_imag_flat),

        .y_real_flat(y_real_flat),
        .y_imag_flat(y_imag_flat)
    );

    initial begin
        // 1. Generate inputs in Q8.8 format from [-2, 2]
        for (i = 0; i < 1024; i = i + 1) begin
            x_real_flat[i*16 +: 16] = $signed(($unsigned($random(seed)) % 5 - 2) <<< 8);
            x_imag_flat[i*16 +: 16] = 16'sd0;
        end

        // 2. Compute twiddles (e^(-j2πk/1024)) in Q8.8
        for (i = 0; i < 512; i = i + 1) begin
            W_real[i] = $rtoi($cos(6.28318530718 * i / 1024.0) * 256); // cos(2πk/N)
            W_imag[i] = -$rtoi($sin(6.28318530718 * i / 1024.0) * 256); // -sin(2πk/N)
        end

        // 3. Pack twiddles for all 10 stages
        for (i = 0; i < 1; i = i + 1) begin
            W1_real[i*16 +: 16] = W_real[i*512];
            W1_imag[i*16 +: 16] = W_imag[i*512];
        end
        for (i = 0; i < 2; i = i + 1) begin
            W2_real[i*16 +: 16] = W_real[i*256];
            W2_imag[i*16 +: 16] = W_imag[i*256];
        end
        for (i = 0; i < 4; i = i + 1) begin
            W3_real[i*16 +: 16] = W_real[i*128];
            W3_imag[i*16 +: 16] = W_imag[i*128];
        end
        for (i = 0; i < 8; i = i + 1) begin
            W4_real[i*16 +: 16] = W_real[i*64];
            W4_imag[i*16 +: 16] = W_imag[i*64];
        end
        for (i = 0; i < 16; i = i + 1) begin
            W5_real[i*16 +: 16] = W_real[i*32];
            W5_imag[i*16 +: 16] = W_imag[i*32];
        end
        for (i = 0; i < 32; i = i + 1) begin
            W6_real[i*16 +: 16] = W_real[i*16];
            W6_imag[i*16 +: 16] = W_imag[i*16];
        end
        for (i = 0; i < 64; i = i + 1) begin
            W7_real[i*16 +: 16] = W_real[i*8];
            W7_imag[i*16 +: 16] = W_imag[i*8];
        end
        for (i = 0; i < 128; i = i + 1) begin
            W8_real[i*16 +: 16] = W_real[i*4];
            W8_imag[i*16 +: 16] = W_imag[i*4];
        end
        for (i = 0; i < 256; i = i + 1) begin
            W9_real[i*16 +: 16] = W_real[i*2];
            W9_imag[i*16 +: 16] = W_imag[i*2];
        end
        for (i = 0; i < 512; i = i + 1) begin
            W10_real[i*16 +: 16] = W_real[i];
            W10_imag[i*16 +: 16] = W_imag[i];
        end

        #50;
        $display("========= Input X[n] (Q8.8) =========");
            for (i = 0; i < 1024; i = i + 1) begin
                $display("X[%0d] = %f + j%f", i,
                   $itor($signed(x_real_flat[i*16 +: 16])) / 256.0,
                   $itor($signed(x_imag_flat[i*16 +: 16])) / 256.0);
            end          
         #50;
                     
        $display("========= Stage 1 Output Y1[n] (Q8.8) =========");
        for (i = 0; i < 1024; i = i + 1) begin
            $display("Y1[%0d] = %f + j%f", i,
                $itor($signed(y1_real_flat[i*16 +: 16])) / 256.0,
                $itor($signed(y1_imag_flat[i*16 +: 16])) / 256.0);
        end
                    
        $display("========= Stage 2 Output Y2[n] (Q8.8) =========");
        for (i = 0; i < 1024; i = i + 1) begin
            $display("Y2[%0d] = %f + j%f", i,
                $itor($signed(y2_real_flat[i*16 +: 16])) / 256.0,
                $itor($signed(y2_imag_flat[i*16 +: 16])) / 256.0);
        end
                     
        $display("========= Stage 3 Output Y3[n] (Q8.8) =========");
        for (i = 0; i < 1024; i = i + 1) begin
            $display("Y3[%0d] = %f + j%f", i,
                $itor($signed(y3_real_flat[i*16 +: 16])) / 256.0,
                $itor($signed(y3_imag_flat[i*16 +: 16])) / 256.0);
        end
                     
        $display("========= Stage 4 Output Y4[n] (Q8.8) =========");
        for (i = 0; i < 1024; i = i + 1) begin
            $display("Y4[%0d] = %f + j%f", i,
                $itor($signed(y4_real_flat[i*16 +: 16])) / 256.0,
                $itor($signed(y4_imag_flat[i*16 +: 16])) / 256.0);
        end
                     
        $display("========= Stage 5 Output Y5[n] (Q8.8) =========");
        for (i = 0; i < 1024; i = i + 1) begin
            $display("Y5[%0d] = %f + j%f", i,
                $itor($signed(y5_real_flat[i*16 +: 16])) / 256.0,
                $itor($signed(y5_imag_flat[i*16 +: 16])) / 256.0);
        end
                     
        $display("========= Stage 6 Output Y3[n] (Q8.8) =========");
        for (i = 0; i < 1024; i = i + 1) begin
            $display("Y6[%0d] = %f + j%f", i,
                $itor($signed(y6_real_flat[i*16 +: 16])) / 256.0,
                $itor($signed(y6_imag_flat[i*16 +: 16])) / 256.0);
        end
                     
        $display("========= Stage 7 Output Y7[n] (Q8.8) =========");
        for (i = 0; i < 1024; i = i + 1) begin
            $display("Y7[%0d] = %f + j%f", i,
                $itor($signed(y7_real_flat[i*16 +: 16])) / 256.0,
                $itor($signed(y7_imag_flat[i*16 +: 16])) / 256.0);
        end
                     
        $display("========= Stage 8 Output Y8[n] (Q8.8) =========");
        for (i = 0; i < 1024; i = i + 1) begin
            $display("Y8[%0d] = %f + j%f", i,
                $itor($signed(y8_real_flat[i*16 +: 16])) / 256.0,
                $itor($signed(y8_imag_flat[i*16 +: 16])) / 256.0);
        end
                     
        $display("========= Stage 9 Output Y9[n] (Q8.8) =========");
        for (i = 0; i < 1024; i = i + 1) begin
            $display("Y9[%0d] = %f + j%f", i,
                $itor($signed(y9_real_flat[i*16 +: 16])) / 256.0,
                $itor($signed(y9_imag_flat[i*16 +: 16])) / 256.0);
        end



        $display("\n========= Final Output Y[n] from fft1024_wrapper =========");
        for (i = 0; i < 1024; i = i + 1) begin
            $display("Y[%0d] = %f + j%f", i,
                $itor($signed(y_real_flat[i*16 +: 16])) / 256.0,
                $itor($signed(y_imag_flat[i*16 +: 16])) / 256.0);
        end

        $finish;
    end

endmodule

