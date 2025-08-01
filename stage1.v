`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10.07.2025 07:12:55
// Design Name: 
// Module Name: stage1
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


//////////// ---------- stage 1 -----------------




module fft1024_stage1 (
    input  wire [16*1024-1:0] x_real_flat,
    input  wire [16*1024-1:0] x_imag_flat,
    input  wire [15:0] W1_real, W1_imag,  // Only W0 used in stage 1

    output wire [16*1024-1:0] y_real_flat,
    output wire [16*1024-1:0] y_imag_flat
);

    // Internal unpacked arrays
    wire signed [15:0] x_real[0:1023];
    wire signed [15:0] x_imag[0:1023];

    wire signed [15:0] y_real[0:1023];
    wire signed [15:0] y_imag[0:1023];

    genvar k;
    generate
        for (k = 0; k < 1024; k = k + 1) begin : unpack_inputs
            assign x_real[k] = x_real_flat[16*k +: 16];
            assign x_imag[k] = x_imag_flat[16*k +: 16];
        end
    endgenerate

    // Pack outputs back to flat
    genvar j;
    generate
        for (j = 0; j < 1024; j = j + 1) begin : pack_outputs
            assign y_real_flat[16*j +: 16] = y_real[j];
            assign y_imag_flat[16*j +: 16] = y_imag[j];
        end
    endgenerate



    // Butterfly pairs: 
        radix_2_bfly #(.WIDTH(16)) bfly0 (
           .x0_real(x_real[0]),   .x0_imag(x_imag[0]),
           .x1_real(x_real[512]), .x1_imag(x_imag[512]),
           .W_real(W1_real), .W_imag(W1_imag), 
           .X0_real(y_real[0]),   .X0_imag(y_imag[0]),
           .X1_real(y_real[1]),   .X1_imag(y_imag[1])
        );

        radix_2_bfly #(.WIDTH(16)) bfly1 (
            .x0_real(x_real[256]),   .x0_imag(x_imag[256]),
            .x1_real(x_real[768]),   .x1_imag(x_imag[768]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[2]),     .X0_imag(y_imag[2]),
            .X1_real(y_real[3]),     .X1_imag(y_imag[3])
        );
        
        radix_2_bfly #(.WIDTH(16)) bfly2 (
            .x0_real(x_real[128]),   .x0_imag(x_imag[128]),
            .x1_real(x_real[640]),   .x1_imag(x_imag[640]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[4]),     .X0_imag(y_imag[4]),
            .X1_real(y_real[5]),     .X1_imag(y_imag[5])
        );
        
        radix_2_bfly #(.WIDTH(16)) bfly3 (
            .x0_real(x_real[384]),   .x0_imag(x_imag[384]),
            .x1_real(x_real[896]),   .x1_imag(x_imag[896]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[6]),     .X0_imag(y_imag[6]),
            .X1_real(y_real[7]),     .X1_imag(y_imag[7])
        );
        
        radix_2_bfly #(.WIDTH(16)) bfly4 (
            .x0_real(x_real[64]),    .x0_imag(x_imag[64]),
            .x1_real(x_real[576]),   .x1_imag(x_imag[576]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[8]),     .X0_imag(y_imag[8]),
            .X1_real(y_real[9]),     .X1_imag(y_imag[9])
        );
        
        radix_2_bfly #(.WIDTH(16)) bfly5 (
            .x0_real(x_real[320]),   .x0_imag(x_imag[320]),
            .x1_real(x_real[832]),   .x1_imag(x_imag[832]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[10]),    .X0_imag(y_imag[10]),
            .X1_real(y_real[11]),    .X1_imag(y_imag[11])
        );
        
        radix_2_bfly #(.WIDTH(16)) bfly6 (
            .x0_real(x_real[192]),   .x0_imag(x_imag[192]),
            .x1_real(x_real[704]),   .x1_imag(x_imag[704]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[12]),    .X0_imag(y_imag[12]),
            .X1_real(y_real[13]),    .X1_imag(y_imag[13])
        );
        
        radix_2_bfly #(.WIDTH(16)) bfly7 (
            .x0_real(x_real[448]),   .x0_imag(x_imag[448]),
            .x1_real(x_real[960]),   .x1_imag(x_imag[960]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[14]),    .X0_imag(y_imag[14]),
            .X1_real(y_real[15]),    .X1_imag(y_imag[15])
        );
        
        radix_2_bfly #(.WIDTH(16)) bfly8 (
            .x0_real(x_real[32]),    .x0_imag(x_imag[32]),
            .x1_real(x_real[544]),   .x1_imag(x_imag[544]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[16]),    .X0_imag(y_imag[16]),
            .X1_real(y_real[17]),    .X1_imag(y_imag[17])
        );
        
        radix_2_bfly #(.WIDTH(16)) bfly9 (
            .x0_real(x_real[288]),   .x0_imag(x_imag[288]),
            .x1_real(x_real[800]),   .x1_imag(x_imag[800]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[18]),    .X0_imag(y_imag[18]),
            .X1_real(y_real[19]),    .X1_imag(y_imag[19])
        );
        
        radix_2_bfly #(.WIDTH(16)) bfly10 (
            .x0_real(x_real[160]),   .x0_imag(x_imag[160]),
            .x1_real(x_real[672]),   .x1_imag(x_imag[672]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[20]),    .X0_imag(y_imag[20]),
            .X1_real(y_real[21]),    .X1_imag(y_imag[21])
        );
        
        radix_2_bfly #(.WIDTH(16)) bfly11 (
            .x0_real(x_real[416]),   .x0_imag(x_imag[416]),
            .x1_real(x_real[928]),   .x1_imag(x_imag[928]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[22]),    .X0_imag(y_imag[22]),
            .X1_real(y_real[23]),    .X1_imag(y_imag[23])
        );
        
        radix_2_bfly #(.WIDTH(16)) bfly12 (
            .x0_real(x_real[96]),    .x0_imag(x_imag[96]),
            .x1_real(x_real[608]),   .x1_imag(x_imag[608]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[24]),    .X0_imag(y_imag[24]),
            .X1_real(y_real[25]),    .X1_imag(y_imag[25])
        );
        
        radix_2_bfly #(.WIDTH(16)) bfly13 (
            .x0_real(x_real[352]),   .x0_imag(x_imag[352]),
            .x1_real(x_real[864]),   .x1_imag(x_imag[864]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[26]),    .X0_imag(y_imag[26]),
            .X1_real(y_real[27]),    .X1_imag(y_imag[27])
        );
        
        radix_2_bfly #(.WIDTH(16)) bfly14 (
            .x0_real(x_real[224]),   .x0_imag(x_imag[224]),
            .x1_real(x_real[736]),   .x1_imag(x_imag[736]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[28]),    .X0_imag(y_imag[28]),
            .X1_real(y_real[29]),    .X1_imag(y_imag[29])
        );
        
        radix_2_bfly #(.WIDTH(16)) bfly15 (
            .x0_real(x_real[480]),   .x0_imag(x_imag[480]),
            .x1_real(x_real[992]),   .x1_imag(x_imag[992]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[30]),    .X0_imag(y_imag[30]),
            .X1_real(y_real[31]),    .X1_imag(y_imag[31])
        );
        
        radix_2_bfly #(.WIDTH(16)) bfly16 (
            .x0_real(x_real[16]),    .x0_imag(x_imag[16]),
            .x1_real(x_real[528]),   .x1_imag(x_imag[528]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[32]),    .X0_imag(y_imag[32]),
            .X1_real(y_real[33]),    .X1_imag(y_imag[33])
        );
        
        radix_2_bfly #(.WIDTH(16)) bfly17 (
            .x0_real(x_real[272]),   .x0_imag(x_imag[272]),
            .x1_real(x_real[784]),   .x1_imag(x_imag[784]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[34]),    .X0_imag(y_imag[34]),
            .X1_real(y_real[35]),    .X1_imag(y_imag[35])
        );
        
        radix_2_bfly #(.WIDTH(16)) bfly18 (
            .x0_real(x_real[144]),   .x0_imag(x_imag[144]),
            .x1_real(x_real[656]),   .x1_imag(x_imag[656]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[36]),    .X0_imag(y_imag[36]),
            .X1_real(y_real[37]),    .X1_imag(y_imag[37])
        );
        
        radix_2_bfly #(.WIDTH(16)) bfly19 (
            .x0_real(x_real[400]),   .x0_imag(x_imag[400]),
            .x1_real(x_real[912]),   .x1_imag(x_imag[912]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[38]),    .X0_imag(y_imag[38]),
            .X1_real(y_real[39]),    .X1_imag(y_imag[39])
        );
        
        radix_2_bfly #(.WIDTH(16)) bfly20 (
            .x0_real(x_real[80]),    .x0_imag(x_imag[80]),
            .x1_real(x_real[592]),   .x1_imag(x_imag[592]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[40]),    .X0_imag(y_imag[40]),
            .X1_real(y_real[41]),    .X1_imag(y_imag[41])
        );
        
        radix_2_bfly #(.WIDTH(16)) bfly21 (
            .x0_real(x_real[336]),   .x0_imag(x_imag[336]),
            .x1_real(x_real[848]),   .x1_imag(x_imag[848]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[42]),    .X0_imag(y_imag[42]),
            .X1_real(y_real[43]),    .X1_imag(y_imag[43])
        );
        
        radix_2_bfly #(.WIDTH(16)) bfly22 (
            .x0_real(x_real[208]),   .x0_imag(x_imag[208]),
            .x1_real(x_real[720]),   .x1_imag(x_imag[720]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[44]),    .X0_imag(y_imag[44]),
            .X1_real(y_real[45]),    .X1_imag(y_imag[45])
        );
        
        radix_2_bfly #(.WIDTH(16)) bfly23 (
            .x0_real(x_real[464]),   .x0_imag(x_imag[464]),
            .x1_real(x_real[976]),   .x1_imag(x_imag[976]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[46]),    .X0_imag(y_imag[46]),
            .X1_real(y_real[47]),    .X1_imag(y_imag[47])
        );
        
        radix_2_bfly #(.WIDTH(16)) bfly24 (
            .x0_real(x_real[48]),    .x0_imag(x_imag[48]),
            .x1_real(x_real[560]),   .x1_imag(x_imag[560]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[48]),    .X0_imag(y_imag[48]),
            .X1_real(y_real[49]),    .X1_imag(y_imag[49])
        );
        
        radix_2_bfly #(.WIDTH(16)) bfly25 (
            .x0_real(x_real[304]),   .x0_imag(x_imag[304]),
            .x1_real(x_real[816]),   .x1_imag(x_imag[816]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[50]),    .X0_imag(y_imag[50]),
            .X1_real(y_real[51]),    .X1_imag(y_imag[51])
        );
        
        radix_2_bfly #(.WIDTH(16)) bfly26 (
            .x0_real(x_real[176]),   .x0_imag(x_imag[176]),
            .x1_real(x_real[688]),   .x1_imag(x_imag[688]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[52]),    .X0_imag(y_imag[52]),
            .X1_real(y_real[53]),    .X1_imag(y_imag[53])
        );
        
        radix_2_bfly #(.WIDTH(16)) bfly27 (
            .x0_real(x_real[432]),   .x0_imag(x_imag[432]),
            .x1_real(x_real[944]),   .x1_imag(x_imag[944]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[54]),    .X0_imag(y_imag[54]),
            .X1_real(y_real[55]),    .X1_imag(y_imag[55])
        );
        
        radix_2_bfly #(.WIDTH(16)) bfly28 (
            .x0_real(x_real[112]),   .x0_imag(x_imag[112]),
            .x1_real(x_real[624]),   .x1_imag(x_imag[624]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[56]),    .X0_imag(y_imag[56]),
            .X1_real(y_real[57]),    .X1_imag(y_imag[57])
        );
        
        radix_2_bfly #(.WIDTH(16)) bfly29 (
            .x0_real(x_real[368]),   .x0_imag(x_imag[368]),
            .x1_real(x_real[880]),   .x1_imag(x_imag[880]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[58]),    .X0_imag(y_imag[58]),
            .X1_real(y_real[59]),    .X1_imag(y_imag[59])
        );
        
        radix_2_bfly #(.WIDTH(16)) bfly30 (
            .x0_real(x_real[240]),   .x0_imag(x_imag[240]),
            .x1_real(x_real[752]),   .x1_imag(x_imag[752]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[60]),    .X0_imag(y_imag[60]),
            .X1_real(y_real[61]),    .X1_imag(y_imag[61])
        );
        
        radix_2_bfly #(.WIDTH(16)) bfly31 (
            .x0_real(x_real[496]),   .x0_imag(x_imag[496]),
            .x1_real(x_real[1008]),  .x1_imag(x_imag[1008]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[62]),    .X0_imag(y_imag[62]),
            .X1_real(y_real[63]),    .X1_imag(y_imag[63])
        );
        
        radix_2_bfly #(.WIDTH(16)) bfly32 (
            .x0_real(x_real[8]),     .x0_imag(x_imag[8]),
            .x1_real(x_real[520]),   .x1_imag(x_imag[520]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[64]),    .X0_imag(y_imag[64]),
            .X1_real(y_real[65]),    .X1_imag(y_imag[65])
        );
        
        radix_2_bfly #(.WIDTH(16)) bfly33 (
            .x0_real(x_real[264]),   .x0_imag(x_imag[264]),
            .x1_real(x_real[776]),   .x1_imag(x_imag[776]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[66]),    .X0_imag(y_imag[66]),
            .X1_real(y_real[67]),    .X1_imag(y_imag[67])
        );
        
        radix_2_bfly #(.WIDTH(16)) bfly34 (
            .x0_real(x_real[136]),   .x0_imag(x_imag[136]),
            .x1_real(x_real[648]),   .x1_imag(x_imag[648]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[68]),    .X0_imag(y_imag[68]),
            .X1_real(y_real[69]),    .X1_imag(y_imag[69])
        );
        
        radix_2_bfly #(.WIDTH(16)) bfly35 (
            .x0_real(x_real[392]),   .x0_imag(x_imag[392]),
            .x1_real(x_real[904]),   .x1_imag(x_imag[904]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[70]),    .X0_imag(y_imag[70]),
            .X1_real(y_real[71]),    .X1_imag(y_imag[71])
        );
        
        radix_2_bfly #(.WIDTH(16)) bfly36 (
            .x0_real(x_real[72]),    .x0_imag(x_imag[72]),
            .x1_real(x_real[584]),   .x1_imag(x_imag[584]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[72]),    .X0_imag(y_imag[72]),
            .X1_real(y_real[73]),    .X1_imag(y_imag[73])
        );
        
        radix_2_bfly #(.WIDTH(16)) bfly37 (
            .x0_real(x_real[328]),   .x0_imag(x_imag[328]),
            .x1_real(x_real[840]),   .x1_imag(x_imag[840]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[74]),    .X0_imag(y_imag[74]),
            .X1_real(y_real[75]),    .X1_imag(y_imag[75])
        );
        
        radix_2_bfly #(.WIDTH(16)) bfly38 (
            .x0_real(x_real[200]),   .x0_imag(x_imag[200]),
            .x1_real(x_real[712]),   .x1_imag(x_imag[712]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[76]),    .X0_imag(y_imag[76]),
            .X1_real(y_real[77]),    .X1_imag(y_imag[77])
        );
        
        radix_2_bfly #(.WIDTH(16)) bfly39 (
            .x0_real(x_real[456]),   .x0_imag(x_imag[456]),
            .x1_real(x_real[968]),   .x1_imag(x_imag[968]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[78]),    .X0_imag(y_imag[78]),
            .X1_real(y_real[79]),    .X1_imag(y_imag[79])
        );
        
        radix_2_bfly #(.WIDTH(16)) bfly40 (
            .x0_real(x_real[40]),    .x0_imag(x_imag[40]),
            .x1_real(x_real[552]),   .x1_imag(x_imag[552]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[80]),    .X0_imag(y_imag[80]),
            .X1_real(y_real[81]),    .X1_imag(y_imag[81])
        );
        
        radix_2_bfly #(.WIDTH(16)) bfly41 (
            .x0_real(x_real[296]),   .x0_imag(x_imag[296]),
            .x1_real(x_real[808]),   .x1_imag(x_imag[808]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[82]),    .X0_imag(y_imag[82]),
            .X1_real(y_real[83]),    .X1_imag(y_imag[83])
        );
        
        radix_2_bfly #(.WIDTH(16)) bfly42 (
            .x0_real(x_real[168]),   .x0_imag(x_imag[168]),
            .x1_real(x_real[680]),   .x1_imag(x_imag[680]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[84]),    .X0_imag(y_imag[84]),
            .X1_real(y_real[85]),    .X1_imag(y_imag[85])
        );
        
        radix_2_bfly #(.WIDTH(16)) bfly43 (
            .x0_real(x_real[424]),   .x0_imag(x_imag[424]),
            .x1_real(x_real[936]),   .x1_imag(x_imag[936]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[86]),    .X0_imag(y_imag[86]),
            .X1_real(y_real[87]),    .X1_imag(y_imag[87])
        );
        
        radix_2_bfly #(.WIDTH(16)) bfly44 (
            .x0_real(x_real[104]),   .x0_imag(x_imag[104]),
            .x1_real(x_real[616]),   .x1_imag(x_imag[616]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[88]),    .X0_imag(y_imag[88]),
            .X1_real(y_real[89]),    .X1_imag(y_imag[89])
        );
        
        radix_2_bfly #(.WIDTH(16)) bfly45 (
            .x0_real(x_real[360]),   .x0_imag(x_imag[360]),
            .x1_real(x_real[872]),   .x1_imag(x_imag[872]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[90]),    .X0_imag(y_imag[90]),
            .X1_real(y_real[91]),    .X1_imag(y_imag[91])
        );
        
        radix_2_bfly #(.WIDTH(16)) bfly46 (
            .x0_real(x_real[232]),   .x0_imag(x_imag[232]),
            .x1_real(x_real[744]),   .x1_imag(x_imag[744]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[92]),    .X0_imag(y_imag[92]),
            .X1_real(y_real[93]),    .X1_imag(y_imag[93])
        );
        
        radix_2_bfly #(.WIDTH(16)) bfly47 (
            .x0_real(x_real[488]),   .x0_imag(x_imag[488]),
            .x1_real(x_real[1000]),  .x1_imag(x_imag[1000]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[94]),    .X0_imag(y_imag[94]),
            .X1_real(y_real[95]),    .X1_imag(y_imag[95])
        );
        
        radix_2_bfly #(.WIDTH(16)) bfly48 (
            .x0_real(x_real[24]),    .x0_imag(x_imag[24]),
            .x1_real(x_real[536]),   .x1_imag(x_imag[536]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[96]),    .X0_imag(y_imag[96]),
            .X1_real(y_real[97]),    .X1_imag(y_imag[97])
        );
        
        radix_2_bfly #(.WIDTH(16)) bfly49 (
            .x0_real(x_real[280]),   .x0_imag(x_imag[280]),
            .x1_real(x_real[792]),   .x1_imag(x_imag[792]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[98]),    .X0_imag(y_imag[98]),
            .X1_real(y_real[99]),    .X1_imag(y_imag[99])
        );
        
        radix_2_bfly #(.WIDTH(16)) bfly50 (
            .x0_real(x_real[152]),   .x0_imag(x_imag[152]),
            .x1_real(x_real[664]),   .x1_imag(x_imag[664]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[100]),   .X0_imag(y_imag[100]),
            .X1_real(y_real[101]),   .X1_imag(y_imag[101])
        );
        
        radix_2_bfly #(.WIDTH(16)) bfly51 (
            .x0_real(x_real[408]),   .x0_imag(x_imag[408]),
            .x1_real(x_real[920]),   .x1_imag(x_imag[920]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[102]),   .X0_imag(y_imag[102]),
            .X1_real(y_real[103]),   .X1_imag(y_imag[103])
        );
        
        radix_2_bfly #(.WIDTH(16)) bfly52 (
            .x0_real(x_real[88]),    .x0_imag(x_imag[88]),
            .x1_real(x_real[600]),   .x1_imag(x_imag[600]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[104]),   .X0_imag(y_imag[104]),
            .X1_real(y_real[105]),   .X1_imag(y_imag[105])
        );
        
        radix_2_bfly #(.WIDTH(16)) bfly53 (
            .x0_real(x_real[344]),   .x0_imag(x_imag[344]),
            .x1_real(x_real[856]),   .x1_imag(x_imag[856]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[106]),   .X0_imag(y_imag[106]),
            .X1_real(y_real[107]),   .X1_imag(y_imag[107])
        );
        
        radix_2_bfly #(.WIDTH(16)) bfly54 (
            .x0_real(x_real[216]),   .x0_imag(x_imag[216]),
            .x1_real(x_real[728]),   .x1_imag(x_imag[728]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[108]),   .X0_imag(y_imag[108]),
            .X1_real(y_real[109]),   .X1_imag(y_imag[109])
        );
        
        radix_2_bfly #(.WIDTH(16)) bfly55 (
            .x0_real(x_real[472]),   .x0_imag(x_imag[472]),
            .x1_real(x_real[984]),   .x1_imag(x_imag[984]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[110]),   .X0_imag(y_imag[110]),
            .X1_real(y_real[111]),   .X1_imag(y_imag[111])
        );
        
        radix_2_bfly #(.WIDTH(16)) bfly56 (
            .x0_real(x_real[56]),    .x0_imag(x_imag[56]),
            .x1_real(x_real[568]),   .x1_imag(x_imag[568]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[112]),   .X0_imag(y_imag[112]),
            .X1_real(y_real[113]),   .X1_imag(y_imag[113])
        );
        
        radix_2_bfly #(.WIDTH(16)) bfly57 (
            .x0_real(x_real[312]),   .x0_imag(x_imag[312]),
            .x1_real(x_real[824]),   .x1_imag(x_imag[824]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[114]),   .X0_imag(y_imag[114]),
            .X1_real(y_real[115]),   .X1_imag(y_imag[115])
        );
        
        radix_2_bfly #(.WIDTH(16)) bfly58 (
            .x0_real(x_real[184]),   .x0_imag(x_imag[184]),
            .x1_real(x_real[696]),   .x1_imag(x_imag[696]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[116]),   .X0_imag(y_imag[116]),
            .X1_real(y_real[117]),   .X1_imag(y_imag[117])
        );
        
        radix_2_bfly #(.WIDTH(16)) bfly59 (
            .x0_real(x_real[440]),   .x0_imag(x_imag[440]),
            .x1_real(x_real[952]),   .x1_imag(x_imag[952]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[118]),   .X0_imag(y_imag[118]),
            .X1_real(y_real[119]),   .X1_imag(y_imag[119])
        );
        
        radix_2_bfly #(.WIDTH(16)) bfly60 (
            .x0_real(x_real[120]),   .x0_imag(x_imag[120]),
            .x1_real(x_real[632]),   .x1_imag(x_imag[632]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[120]),   .X0_imag(y_imag[120]),
            .X1_real(y_real[121]),   .X1_imag(y_imag[121])
        );
        
        radix_2_bfly #(.WIDTH(16)) bfly61 (
            .x0_real(x_real[376]),   .x0_imag(x_imag[376]),
            .x1_real(x_real[888]),   .x1_imag(x_imag[888]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[122]),   .X0_imag(y_imag[122]),
            .X1_real(y_real[123]),   .X1_imag(y_imag[123])
        );
        
        radix_2_bfly #(.WIDTH(16)) bfly62 (
            .x0_real(x_real[248]),   .x0_imag(x_imag[248]),
            .x1_real(x_real[760]),   .x1_imag(x_imag[760]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[124]),   .X0_imag(y_imag[124]),
            .X1_real(y_real[125]),   .X1_imag(y_imag[125])
        );
        
        radix_2_bfly #(.WIDTH(16)) bfly63 (
            .x0_real(x_real[504]),   .x0_imag(x_imag[504]),
            .x1_real(x_real[1016]),  .x1_imag(x_imag[1016]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[126]),   .X0_imag(y_imag[126]),
            .X1_real(y_real[127]),   .X1_imag(y_imag[127])
        );
        
        radix_2_bfly #(.WIDTH(16)) bfly64 (
            .x0_real(x_real[4]),     .x0_imag(x_imag[4]),
            .x1_real(x_real[516]),   .x1_imag(x_imag[516]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[128]),   .X0_imag(y_imag[128]),
            .X1_real(y_real[129]),   .X1_imag(y_imag[129])
        );
        
        radix_2_bfly #(.WIDTH(16)) bfly65 (
            .x0_real(x_real[260]),   .x0_imag(x_imag[260]),
            .x1_real(x_real[772]),   .x1_imag(x_imag[772]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[130]),   .X0_imag(y_imag[130]),
            .X1_real(y_real[131]),   .X1_imag(y_imag[131])
        );
        
        radix_2_bfly #(.WIDTH(16)) bfly66 (
            .x0_real(x_real[132]),   .x0_imag(x_imag[132]),
            .x1_real(x_real[644]),   .x1_imag(x_imag[644]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[132]),   .X0_imag(y_imag[132]),
            .X1_real(y_real[133]),   .X1_imag(y_imag[133])
        );
        
        radix_2_bfly #(.WIDTH(16)) bfly67 (
            .x0_real(x_real[388]),   .x0_imag(x_imag[388]),
            .x1_real(x_real[900]),   .x1_imag(x_imag[900]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[134]),   .X0_imag(y_imag[134]),
            .X1_real(y_real[135]),   .X1_imag(y_imag[135])
        );

        radix_2_bfly #(.WIDTH(16)) bfly68 (
            .x0_real(x_real[68]),    .x0_imag(x_imag[68]),
            .x1_real(x_real[580]),   .x1_imag(x_imag[580]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[136]),   .X0_imag(y_imag[136]),
            .X1_real(y_real[137]),   .X1_imag(y_imag[137])
        );
        
        radix_2_bfly #(.WIDTH(16)) bfly69 (
            .x0_real(x_real[324]),   .x0_imag(x_imag[324]),
            .x1_real(x_real[836]),   .x1_imag(x_imag[836]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[138]),   .X0_imag(y_imag[138]),
            .X1_real(y_real[139]),   .X1_imag(y_imag[139])
        );
        
        radix_2_bfly #(.WIDTH(16)) bfly70 (
            .x0_real(x_real[196]),   .x0_imag(x_imag[196]),
            .x1_real(x_real[708]),   .x1_imag(x_imag[708]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[140]),   .X0_imag(y_imag[140]),
            .X1_real(y_real[141]),   .X1_imag(y_imag[141])
        );
        
        radix_2_bfly #(.WIDTH(16)) bfly71 (
            .x0_real(x_real[452]),   .x0_imag(x_imag[452]),
            .x1_real(x_real[964]),   .x1_imag(x_imag[964]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[142]),   .X0_imag(y_imag[142]),
            .X1_real(y_real[143]),   .X1_imag(y_imag[143])
        );
        
        radix_2_bfly #(.WIDTH(16)) bfly72 (
            .x0_real(x_real[36]),    .x0_imag(x_imag[36]),
            .x1_real(x_real[548]),   .x1_imag(x_imag[548]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[144]),   .X0_imag(y_imag[144]),
            .X1_real(y_real[145]),   .X1_imag(y_imag[145])
        );
        
        radix_2_bfly #(.WIDTH(16)) bfly73 (
            .x0_real(x_real[292]),   .x0_imag(x_imag[292]),
            .x1_real(x_real[804]),   .x1_imag(x_imag[804]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[146]),   .X0_imag(y_imag[146]),
            .X1_real(y_real[147]),   .X1_imag(y_imag[147])
        );
        
        radix_2_bfly #(.WIDTH(16)) bfly74 (
            .x0_real(x_real[164]),   .x0_imag(x_imag[164]),
            .x1_real(x_real[676]),   .x1_imag(x_imag[676]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[148]),   .X0_imag(y_imag[148]),
            .X1_real(y_real[149]),   .X1_imag(y_imag[149])
        );
        
        radix_2_bfly #(.WIDTH(16)) bfly75 (
            .x0_real(x_real[420]),   .x0_imag(x_imag[420]),
            .x1_real(x_real[932]),   .x1_imag(x_imag[932]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[150]),   .X0_imag(y_imag[150]),
            .X1_real(y_real[151]),   .X1_imag(y_imag[151])
        );
        
        radix_2_bfly #(.WIDTH(16)) bfly76 (
            .x0_real(x_real[100]),   .x0_imag(x_imag[100]),
            .x1_real(x_real[612]),   .x1_imag(x_imag[612]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[152]),   .X0_imag(y_imag[152]),
            .X1_real(y_real[153]),   .X1_imag(y_imag[153])
        );
        
        radix_2_bfly #(.WIDTH(16)) bfly77 (
            .x0_real(x_real[356]),   .x0_imag(x_imag[356]),
            .x1_real(x_real[868]),   .x1_imag(x_imag[868]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[154]),   .X0_imag(y_imag[154]),
            .X1_real(y_real[155]),   .X1_imag(y_imag[155])
        );
        
        radix_2_bfly #(.WIDTH(16)) bfly78 (
            .x0_real(x_real[228]),   .x0_imag(x_imag[228]),
            .x1_real(x_real[740]),   .x1_imag(x_imag[740]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[156]),   .X0_imag(y_imag[156]),
            .X1_real(y_real[157]),   .X1_imag(y_imag[157])
        );
        
        radix_2_bfly #(.WIDTH(16)) bfly79 (
            .x0_real(x_real[484]),   .x0_imag(x_imag[484]),
            .x1_real(x_real[996]),   .x1_imag(x_imag[996]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[158]),   .X0_imag(y_imag[158]),
            .X1_real(y_real[159]),   .X1_imag(y_imag[159])
        );
        
                radix_2_bfly #(.WIDTH(16)) bfly80 (
            .x0_real(x_real[20]),   .x0_imag(x_imag[20]),
            .x1_real(x_real[532]),   .x1_imag(x_imag[532]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[160]),   .X0_imag(y_imag[160]),
            .X1_real(y_real[161]),   .X1_imag(y_imag[161])
        );
        radix_2_bfly #(.WIDTH(16)) bfly81 (
            .x0_real(x_real[276]),   .x0_imag(x_imag[276]),
            .x1_real(x_real[788]),   .x1_imag(x_imag[788]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[162]),   .X0_imag(y_imag[162]),
            .X1_real(y_real[163]),   .X1_imag(y_imag[163])
        );
        radix_2_bfly #(.WIDTH(16)) bfly82 (
            .x0_real(x_real[148]),   .x0_imag(x_imag[148]),
            .x1_real(x_real[660]),   .x1_imag(x_imag[660]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[164]),   .X0_imag(y_imag[164]),
            .X1_real(y_real[165]),   .X1_imag(y_imag[165])
        );
        radix_2_bfly #(.WIDTH(16)) bfly83 (
            .x0_real(x_real[404]),   .x0_imag(x_imag[404]),
            .x1_real(x_real[916]),   .x1_imag(x_imag[916]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[166]),   .X0_imag(y_imag[166]),
            .X1_real(y_real[167]),   .X1_imag(y_imag[167])
        );
        radix_2_bfly #(.WIDTH(16)) bfly84 (
            .x0_real(x_real[84]),   .x0_imag(x_imag[84]),
            .x1_real(x_real[596]),   .x1_imag(x_imag[596]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[168]),   .X0_imag(y_imag[168]),
            .X1_real(y_real[169]),   .X1_imag(y_imag[169])
        );
        radix_2_bfly #(.WIDTH(16)) bfly85 (
            .x0_real(x_real[340]),   .x0_imag(x_imag[340]),
            .x1_real(x_real[852]),   .x1_imag(x_imag[852]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[170]),   .X0_imag(y_imag[170]),
            .X1_real(y_real[171]),   .X1_imag(y_imag[171])
        );
        radix_2_bfly #(.WIDTH(16)) bfly86 (
            .x0_real(x_real[212]),   .x0_imag(x_imag[212]),
            .x1_real(x_real[724]),   .x1_imag(x_imag[724]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[172]),   .X0_imag(y_imag[172]),
            .X1_real(y_real[173]),   .X1_imag(y_imag[173])
        );
        radix_2_bfly #(.WIDTH(16)) bfly87 (
            .x0_real(x_real[468]),   .x0_imag(x_imag[468]),
            .x1_real(x_real[980]),   .x1_imag(x_imag[980]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[174]),   .X0_imag(y_imag[174]),
            .X1_real(y_real[175]),   .X1_imag(y_imag[175])
        );
        radix_2_bfly #(.WIDTH(16)) bfly88 (
            .x0_real(x_real[52]),   .x0_imag(x_imag[52]),
            .x1_real(x_real[564]),   .x1_imag(x_imag[564]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[176]),   .X0_imag(y_imag[176]),
            .X1_real(y_real[177]),   .X1_imag(y_imag[177])
        );
        radix_2_bfly #(.WIDTH(16)) bfly89 (
            .x0_real(x_real[308]),   .x0_imag(x_imag[308]),
            .x1_real(x_real[820]),   .x1_imag(x_imag[820]),
            .W_real(W1_real), .W_imag(W1_imag), 
            .X0_real(y_real[178]),   .X0_imag(y_imag[178]),
            .X1_real(y_real[179]),   .X1_imag(y_imag[179])
        );
        
        radix_2_bfly #(.WIDTH(16)) bfly90 (
               .x0_real(x_real[180]),    .x0_imag(x_imag[180]),
               .x1_real(x_real[692]),    .x1_imag(x_imag[692]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[180]),    .X0_imag(y_imag[180]),
               .X1_real(y_real[181]),    .X1_imag(y_imag[181])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly91 (
               .x0_real(x_real[436]),    .x0_imag(x_imag[436]),
               .x1_real(x_real[948]),    .x1_imag(x_imag[948]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[182]),    .X0_imag(y_imag[182]),
               .X1_real(y_real[183]),    .X1_imag(y_imag[183])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly92 (
               .x0_real(x_real[116]),    .x0_imag(x_imag[116]),
               .x1_real(x_real[628]),    .x1_imag(x_imag[628]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[184]),    .X0_imag(y_imag[184]),
               .X1_real(y_real[185]),    .X1_imag(y_imag[185])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly93 (
               .x0_real(x_real[372]),    .x0_imag(x_imag[372]),
               .x1_real(x_real[884]),    .x1_imag(x_imag[884]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[186]),    .X0_imag(y_imag[186]),
               .X1_real(y_real[187]),    .X1_imag(y_imag[187])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly94 (
               .x0_real(x_real[244]),    .x0_imag(x_imag[244]),
               .x1_real(x_real[756]),    .x1_imag(x_imag[756]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[188]),    .X0_imag(y_imag[188]),
               .X1_real(y_real[189]),    .X1_imag(y_imag[189])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly95 (
               .x0_real(x_real[500]),    .x0_imag(x_imag[500]),
               .x1_real(x_real[1012]),    .x1_imag(x_imag[1012]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[190]),    .X0_imag(y_imag[190]),
               .X1_real(y_real[191]),    .X1_imag(y_imag[191])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly96 (
               .x0_real(x_real[12]),    .x0_imag(x_imag[12]),
               .x1_real(x_real[524]),    .x1_imag(x_imag[524]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[192]),    .X0_imag(y_imag[192]),
               .X1_real(y_real[193]),    .X1_imag(y_imag[193])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly97 (
               .x0_real(x_real[268]),    .x0_imag(x_imag[268]),
               .x1_real(x_real[780]),    .x1_imag(x_imag[780]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[194]),    .X0_imag(y_imag[194]),
               .X1_real(y_real[195]),    .X1_imag(y_imag[195])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly98 (
               .x0_real(x_real[140]),    .x0_imag(x_imag[140]),
               .x1_real(x_real[652]),    .x1_imag(x_imag[652]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[196]),    .X0_imag(y_imag[196]),
               .X1_real(y_real[197]),    .X1_imag(y_imag[197])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly99 (
               .x0_real(x_real[396]),    .x0_imag(x_imag[396]),
               .x1_real(x_real[908]),    .x1_imag(x_imag[908]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[198]),    .X0_imag(y_imag[198]),
               .X1_real(y_real[199]),    .X1_imag(y_imag[199])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly100 (
               .x0_real(x_real[76]),    .x0_imag(x_imag[76]),
               .x1_real(x_real[588]),    .x1_imag(x_imag[588]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[200]),    .X0_imag(y_imag[200]),
               .X1_real(y_real[201]),    .X1_imag(y_imag[201])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly101 (
               .x0_real(x_real[332]),    .x0_imag(x_imag[332]),
               .x1_real(x_real[844]),    .x1_imag(x_imag[844]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[202]),    .X0_imag(y_imag[202]),
               .X1_real(y_real[203]),    .X1_imag(y_imag[203])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly102 (
               .x0_real(x_real[204]),    .x0_imag(x_imag[204]),
               .x1_real(x_real[716]),    .x1_imag(x_imag[716]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[204]),    .X0_imag(y_imag[204]),
               .X1_real(y_real[205]),    .X1_imag(y_imag[205])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly103 (
               .x0_real(x_real[460]),    .x0_imag(x_imag[460]),
               .x1_real(x_real[972]),    .x1_imag(x_imag[972]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[206]),    .X0_imag(y_imag[206]),
               .X1_real(y_real[207]),    .X1_imag(y_imag[207])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly104 (
               .x0_real(x_real[44]),    .x0_imag(x_imag[44]),
               .x1_real(x_real[556]),    .x1_imag(x_imag[556]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[208]),    .X0_imag(y_imag[208]),
               .X1_real(y_real[209]),    .X1_imag(y_imag[209])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly105 (
               .x0_real(x_real[300]),    .x0_imag(x_imag[300]),
               .x1_real(x_real[812]),    .x1_imag(x_imag[812]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[210]),    .X0_imag(y_imag[210]),
               .X1_real(y_real[211]),    .X1_imag(y_imag[211])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly106 (
               .x0_real(x_real[172]),    .x0_imag(x_imag[172]),
               .x1_real(x_real[684]),    .x1_imag(x_imag[684]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[212]),    .X0_imag(y_imag[212]),
               .X1_real(y_real[213]),    .X1_imag(y_imag[213])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly107 (
               .x0_real(x_real[428]),    .x0_imag(x_imag[428]),
               .x1_real(x_real[940]),    .x1_imag(x_imag[940]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[214]),    .X0_imag(y_imag[214]),
               .X1_real(y_real[215]),    .X1_imag(y_imag[215])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly108 (
               .x0_real(x_real[108]),    .x0_imag(x_imag[108]),
               .x1_real(x_real[620]),    .x1_imag(x_imag[620]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[216]),    .X0_imag(y_imag[216]),
               .X1_real(y_real[217]),    .X1_imag(y_imag[217])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly109 (
               .x0_real(x_real[364]),    .x0_imag(x_imag[364]),
               .x1_real(x_real[876]),    .x1_imag(x_imag[876]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[218]),    .X0_imag(y_imag[218]),
               .X1_real(y_real[219]),    .X1_imag(y_imag[219])
             );
             
             radix_2_bfly #(.WIDTH(16)) bfly110 (
               .x0_real(x_real[236]),    .x0_imag(x_imag[236]),
               .x1_real(x_real[748]),    .x1_imag(x_imag[748]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[220]),    .X0_imag(y_imag[220]),
               .X1_real(y_real[221]),    .X1_imag(y_imag[221])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly111 (
               .x0_real(x_real[492]),    .x0_imag(x_imag[492]),
               .x1_real(x_real[1004]),    .x1_imag(x_imag[1004]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[222]),    .X0_imag(y_imag[222]),
               .X1_real(y_real[223]),    .X1_imag(y_imag[223])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly112 (
               .x0_real(x_real[28]),    .x0_imag(x_imag[28]),
               .x1_real(x_real[540]),    .x1_imag(x_imag[540]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[224]),    .X0_imag(y_imag[224]),
               .X1_real(y_real[225]),    .X1_imag(y_imag[225])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly113 (
               .x0_real(x_real[284]),    .x0_imag(x_imag[284]),
               .x1_real(x_real[796]),    .x1_imag(x_imag[796]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[226]),    .X0_imag(y_imag[226]),
               .X1_real(y_real[227]),    .X1_imag(y_imag[227])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly114 (
               .x0_real(x_real[156]),    .x0_imag(x_imag[156]),
               .x1_real(x_real[668]),    .x1_imag(x_imag[668]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[228]),    .X0_imag(y_imag[228]),
               .X1_real(y_real[229]),    .X1_imag(y_imag[229])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly115 (
               .x0_real(x_real[412]),    .x0_imag(x_imag[412]),
               .x1_real(x_real[924]),    .x1_imag(x_imag[924]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[230]),    .X0_imag(y_imag[230]),
               .X1_real(y_real[231]),    .X1_imag(y_imag[231])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly116 (
               .x0_real(x_real[92]),    .x0_imag(x_imag[92]),
               .x1_real(x_real[604]),    .x1_imag(x_imag[604]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[232]),    .X0_imag(y_imag[232]),
               .X1_real(y_real[233]),    .X1_imag(y_imag[233])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly117 (
               .x0_real(x_real[348]),    .x0_imag(x_imag[348]),
               .x1_real(x_real[860]),    .x1_imag(x_imag[860]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[234]),    .X0_imag(y_imag[234]),
               .X1_real(y_real[235]),    .X1_imag(y_imag[235])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly118 (
               .x0_real(x_real[220]),    .x0_imag(x_imag[220]),
               .x1_real(x_real[732]),    .x1_imag(x_imag[732]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[236]),    .X0_imag(y_imag[236]),
               .X1_real(y_real[237]),    .X1_imag(y_imag[237])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly119 (
               .x0_real(x_real[476]),    .x0_imag(x_imag[476]),
               .x1_real(x_real[988]),    .x1_imag(x_imag[988]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[238]),    .X0_imag(y_imag[238]),
               .X1_real(y_real[239]),    .X1_imag(y_imag[239])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly120 (
               .x0_real(x_real[60]),    .x0_imag(x_imag[60]),
               .x1_real(x_real[572]),    .x1_imag(x_imag[572]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[240]),    .X0_imag(y_imag[240]),
               .X1_real(y_real[241]),    .X1_imag(y_imag[241])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly121 (
               .x0_real(x_real[316]),    .x0_imag(x_imag[316]),
               .x1_real(x_real[828]),    .x1_imag(x_imag[828]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[242]),    .X0_imag(y_imag[242]),
               .X1_real(y_real[243]),    .X1_imag(y_imag[243])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly122 (
               .x0_real(x_real[188]),    .x0_imag(x_imag[188]),
               .x1_real(x_real[700]),    .x1_imag(x_imag[700]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[244]),    .X0_imag(y_imag[244]),
               .X1_real(y_real[245]),    .X1_imag(y_imag[245])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly123 (
               .x0_real(x_real[444]),    .x0_imag(x_imag[444]),
               .x1_real(x_real[956]),    .x1_imag(x_imag[956]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[246]),    .X0_imag(y_imag[246]),
               .X1_real(y_real[247]),    .X1_imag(y_imag[247])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly124 (
               .x0_real(x_real[124]),    .x0_imag(x_imag[124]),
               .x1_real(x_real[636]),    .x1_imag(x_imag[636]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[248]),    .X0_imag(y_imag[248]),
               .X1_real(y_real[249]),    .X1_imag(y_imag[249])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly125 (
               .x0_real(x_real[380]),    .x0_imag(x_imag[380]),
               .x1_real(x_real[892]),    .x1_imag(x_imag[892]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[250]),    .X0_imag(y_imag[250]),
               .X1_real(y_real[251]),    .X1_imag(y_imag[251])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly126 (
               .x0_real(x_real[252]),    .x0_imag(x_imag[252]),
               .x1_real(x_real[764]),    .x1_imag(x_imag[764]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[252]),    .X0_imag(y_imag[252]),
               .X1_real(y_real[253]),    .X1_imag(y_imag[253])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly127 (
               .x0_real(x_real[508]),    .x0_imag(x_imag[508]),
               .x1_real(x_real[1020]),    .x1_imag(x_imag[1020]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[254]),    .X0_imag(y_imag[254]),
               .X1_real(y_real[255]),    .X1_imag(y_imag[255])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly128 (
               .x0_real(x_real[2]),    .x0_imag(x_imag[2]),
               .x1_real(x_real[514]),    .x1_imag(x_imag[514]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[256]),    .X0_imag(y_imag[256]),
               .X1_real(y_real[257]),    .X1_imag(y_imag[257])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly129 (
               .x0_real(x_real[258]),    .x0_imag(x_imag[258]),
               .x1_real(x_real[770]),    .x1_imag(x_imag[770]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[258]),    .X0_imag(y_imag[258]),
               .X1_real(y_real[259]),    .X1_imag(y_imag[259])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly130 (
               .x0_real(x_real[130]),    .x0_imag(x_imag[130]),
               .x1_real(x_real[642]),    .x1_imag(x_imag[642]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[260]),    .X0_imag(y_imag[260]),
               .X1_real(y_real[261]),    .X1_imag(y_imag[261])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly131 (
               .x0_real(x_real[386]),    .x0_imag(x_imag[386]),
               .x1_real(x_real[898]),    .x1_imag(x_imag[898]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[262]),    .X0_imag(y_imag[262]),
               .X1_real(y_real[263]),    .X1_imag(y_imag[263])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly132 (
               .x0_real(x_real[66]),    .x0_imag(x_imag[66]),
               .x1_real(x_real[578]),    .x1_imag(x_imag[578]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[264]),    .X0_imag(y_imag[264]),
               .X1_real(y_real[265]),    .X1_imag(y_imag[265])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly133 (
               .x0_real(x_real[322]),    .x0_imag(x_imag[322]),
               .x1_real(x_real[834]),    .x1_imag(x_imag[834]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[266]),    .X0_imag(y_imag[266]),
               .X1_real(y_real[267]),    .X1_imag(y_imag[267])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly134 (
               .x0_real(x_real[194]),    .x0_imag(x_imag[194]),
               .x1_real(x_real[706]),    .x1_imag(x_imag[706]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[268]),    .X0_imag(y_imag[268]),
               .X1_real(y_real[269]),    .X1_imag(y_imag[269])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly135 (
               .x0_real(x_real[450]),    .x0_imag(x_imag[450]),
               .x1_real(x_real[962]),    .x1_imag(x_imag[962]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[270]),    .X0_imag(y_imag[270]),
               .X1_real(y_real[271]),    .X1_imag(y_imag[271])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly136 (
               .x0_real(x_real[34]),    .x0_imag(x_imag[34]),
               .x1_real(x_real[546]),    .x1_imag(x_imag[546]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[272]),    .X0_imag(y_imag[272]),
               .X1_real(y_real[273]),    .X1_imag(y_imag[273])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly137 (
               .x0_real(x_real[290]),    .x0_imag(x_imag[290]),
               .x1_real(x_real[802]),    .x1_imag(x_imag[802]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[274]),    .X0_imag(y_imag[274]),
               .X1_real(y_real[275]),    .X1_imag(y_imag[275])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly138 (
               .x0_real(x_real[162]),    .x0_imag(x_imag[162]),
               .x1_real(x_real[674]),    .x1_imag(x_imag[674]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[276]),    .X0_imag(y_imag[276]),
               .X1_real(y_real[277]),    .X1_imag(y_imag[277])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly139 (
               .x0_real(x_real[418]),    .x0_imag(x_imag[418]),
               .x1_real(x_real[930]),    .x1_imag(x_imag[930]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[278]),    .X0_imag(y_imag[278]),
               .X1_real(y_real[279]),    .X1_imag(y_imag[279])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly140 (
               .x0_real(x_real[98]),    .x0_imag(x_imag[98]),
               .x1_real(x_real[610]),    .x1_imag(x_imag[610]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[280]),    .X0_imag(y_imag[280]),
               .X1_real(y_real[281]),    .X1_imag(y_imag[281])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly141 (
               .x0_real(x_real[354]),    .x0_imag(x_imag[354]),
               .x1_real(x_real[866]),    .x1_imag(x_imag[866]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[282]),    .X0_imag(y_imag[282]),
               .X1_real(y_real[283]),    .X1_imag(y_imag[283])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly142 (
               .x0_real(x_real[226]),    .x0_imag(x_imag[226]),
               .x1_real(x_real[738]),    .x1_imag(x_imag[738]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[284]),    .X0_imag(y_imag[284]),
               .X1_real(y_real[285]),    .X1_imag(y_imag[285])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly143 (
               .x0_real(x_real[482]),    .x0_imag(x_imag[482]),
               .x1_real(x_real[994]),    .x1_imag(x_imag[994]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[286]),    .X0_imag(y_imag[286]),
               .X1_real(y_real[287]),    .X1_imag(y_imag[287])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly144 (
               .x0_real(x_real[18]),    .x0_imag(x_imag[18]),
               .x1_real(x_real[530]),    .x1_imag(x_imag[530]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[288]),    .X0_imag(y_imag[288]),
               .X1_real(y_real[289]),    .X1_imag(y_imag[289])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly145 (
               .x0_real(x_real[274]),    .x0_imag(x_imag[274]),
               .x1_real(x_real[786]),    .x1_imag(x_imag[786]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[290]),    .X0_imag(y_imag[290]),
               .X1_real(y_real[291]),    .X1_imag(y_imag[291])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly146 (
               .x0_real(x_real[146]),    .x0_imag(x_imag[146]),
               .x1_real(x_real[658]),    .x1_imag(x_imag[658]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[292]),    .X0_imag(y_imag[292]),
               .X1_real(y_real[293]),    .X1_imag(y_imag[293])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly147 (
               .x0_real(x_real[402]),    .x0_imag(x_imag[402]),
               .x1_real(x_real[914]),    .x1_imag(x_imag[914]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[294]),    .X0_imag(y_imag[294]),
               .X1_real(y_real[295]),    .X1_imag(y_imag[295])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly148 (
               .x0_real(x_real[82]),    .x0_imag(x_imag[82]),
               .x1_real(x_real[594]),    .x1_imag(x_imag[594]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[296]),    .X0_imag(y_imag[296]),
               .X1_real(y_real[297]),    .X1_imag(y_imag[297])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly149 (
               .x0_real(x_real[338]),    .x0_imag(x_imag[338]),
               .x1_real(x_real[850]),    .x1_imag(x_imag[850]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[298]),    .X0_imag(y_imag[298]),
               .X1_real(y_real[299]),    .X1_imag(y_imag[299])
             );
             
        radix_2_bfly #(.WIDTH(16)) bfly150 (
               .x0_real(x_real[210]),    .x0_imag(x_imag[210]),
               .x1_real(x_real[722]),    .x1_imag(x_imag[722]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[300]),    .X0_imag(y_imag[300]),
               .X1_real(y_real[301]),    .X1_imag(y_imag[301])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly151 (
               .x0_real(x_real[466]),    .x0_imag(x_imag[466]),
               .x1_real(x_real[978]),    .x1_imag(x_imag[978]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[302]),    .X0_imag(y_imag[302]),
               .X1_real(y_real[303]),    .X1_imag(y_imag[303])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly152 (
               .x0_real(x_real[50]),    .x0_imag(x_imag[50]),
               .x1_real(x_real[562]),    .x1_imag(x_imag[562]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[304]),    .X0_imag(y_imag[304]),
               .X1_real(y_real[305]),    .X1_imag(y_imag[305])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly153 (
               .x0_real(x_real[306]),    .x0_imag(x_imag[306]),
               .x1_real(x_real[818]),    .x1_imag(x_imag[818]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[306]),    .X0_imag(y_imag[306]),
               .X1_real(y_real[307]),    .X1_imag(y_imag[307])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly154 (
               .x0_real(x_real[178]),    .x0_imag(x_imag[178]),
               .x1_real(x_real[690]),    .x1_imag(x_imag[690]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[308]),    .X0_imag(y_imag[308]),
               .X1_real(y_real[309]),    .X1_imag(y_imag[309])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly155 (
               .x0_real(x_real[434]),    .x0_imag(x_imag[434]),
               .x1_real(x_real[946]),    .x1_imag(x_imag[946]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[310]),    .X0_imag(y_imag[310]),
               .X1_real(y_real[311]),    .X1_imag(y_imag[311])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly156 (
               .x0_real(x_real[114]),    .x0_imag(x_imag[114]),
               .x1_real(x_real[626]),    .x1_imag(x_imag[626]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[312]),    .X0_imag(y_imag[312]),
               .X1_real(y_real[313]),    .X1_imag(y_imag[313])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly157 (
               .x0_real(x_real[370]),    .x0_imag(x_imag[370]),
               .x1_real(x_real[882]),    .x1_imag(x_imag[882]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[314]),    .X0_imag(y_imag[314]),
               .X1_real(y_real[315]),    .X1_imag(y_imag[315])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly158 (
               .x0_real(x_real[242]),    .x0_imag(x_imag[242]),
               .x1_real(x_real[754]),    .x1_imag(x_imag[754]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[316]),    .X0_imag(y_imag[316]),
               .X1_real(y_real[317]),    .X1_imag(y_imag[317])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly159 (
               .x0_real(x_real[498]),    .x0_imag(x_imag[498]),
               .x1_real(x_real[1010]),    .x1_imag(x_imag[1010]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[318]),    .X0_imag(y_imag[318]),
               .X1_real(y_real[319]),    .X1_imag(y_imag[319])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly160 (
               .x0_real(x_real[10]),    .x0_imag(x_imag[10]),
               .x1_real(x_real[522]),    .x1_imag(x_imag[522]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[320]),    .X0_imag(y_imag[320]),
               .X1_real(y_real[321]),    .X1_imag(y_imag[321])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly161 (
               .x0_real(x_real[266]),    .x0_imag(x_imag[266]),
               .x1_real(x_real[778]),    .x1_imag(x_imag[778]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[322]),    .X0_imag(y_imag[322]),
               .X1_real(y_real[323]),    .X1_imag(y_imag[323])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly162 (
               .x0_real(x_real[138]),    .x0_imag(x_imag[138]),
               .x1_real(x_real[650]),    .x1_imag(x_imag[650]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[324]),    .X0_imag(y_imag[324]),
               .X1_real(y_real[325]),    .X1_imag(y_imag[325])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly163 (
               .x0_real(x_real[394]),    .x0_imag(x_imag[394]),
               .x1_real(x_real[906]),    .x1_imag(x_imag[906]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[326]),    .X0_imag(y_imag[326]),
               .X1_real(y_real[327]),    .X1_imag(y_imag[327])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly164 (
               .x0_real(x_real[74]),    .x0_imag(x_imag[74]),
               .x1_real(x_real[586]),    .x1_imag(x_imag[586]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[328]),    .X0_imag(y_imag[328]),
               .X1_real(y_real[329]),    .X1_imag(y_imag[329])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly165 (
               .x0_real(x_real[330]),    .x0_imag(x_imag[330]),
               .x1_real(x_real[842]),    .x1_imag(x_imag[842]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[330]),    .X0_imag(y_imag[330]),
               .X1_real(y_real[331]),    .X1_imag(y_imag[331])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly166 (
               .x0_real(x_real[202]),    .x0_imag(x_imag[202]),
               .x1_real(x_real[714]),    .x1_imag(x_imag[714]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[332]),    .X0_imag(y_imag[332]),
               .X1_real(y_real[333]),    .X1_imag(y_imag[333])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly167 (
               .x0_real(x_real[458]),    .x0_imag(x_imag[458]),
               .x1_real(x_real[970]),    .x1_imag(x_imag[970]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[334]),    .X0_imag(y_imag[334]),
               .X1_real(y_real[335]),    .X1_imag(y_imag[335])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly168 (
               .x0_real(x_real[42]),    .x0_imag(x_imag[42]),
               .x1_real(x_real[554]),    .x1_imag(x_imag[554]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[336]),    .X0_imag(y_imag[336]),
               .X1_real(y_real[337]),    .X1_imag(y_imag[337])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly169 (
               .x0_real(x_real[298]),    .x0_imag(x_imag[298]),
               .x1_real(x_real[810]),    .x1_imag(x_imag[810]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[338]),    .X0_imag(y_imag[338]),
               .X1_real(y_real[339]),    .X1_imag(y_imag[339])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly170 (
               .x0_real(x_real[170]),    .x0_imag(x_imag[170]),
               .x1_real(x_real[682]),    .x1_imag(x_imag[682]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[340]),    .X0_imag(y_imag[340]),
               .X1_real(y_real[341]),    .X1_imag(y_imag[341])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly171 (
               .x0_real(x_real[426]),    .x0_imag(x_imag[426]),
               .x1_real(x_real[938]),    .x1_imag(x_imag[938]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[342]),    .X0_imag(y_imag[342]),
               .X1_real(y_real[343]),    .X1_imag(y_imag[343])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly172 (
               .x0_real(x_real[106]),    .x0_imag(x_imag[106]),
               .x1_real(x_real[618]),    .x1_imag(x_imag[618]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[344]),    .X0_imag(y_imag[344]),
               .X1_real(y_real[345]),    .X1_imag(y_imag[345])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly173 (
               .x0_real(x_real[362]),    .x0_imag(x_imag[362]),
               .x1_real(x_real[874]),    .x1_imag(x_imag[874]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[346]),    .X0_imag(y_imag[346]),
               .X1_real(y_real[347]),    .X1_imag(y_imag[347])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly174 (
               .x0_real(x_real[234]),    .x0_imag(x_imag[234]),
               .x1_real(x_real[746]),    .x1_imag(x_imag[746]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[348]),    .X0_imag(y_imag[348]),
               .X1_real(y_real[349]),    .X1_imag(y_imag[349])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly175 (
               .x0_real(x_real[490]),    .x0_imag(x_imag[490]),
               .x1_real(x_real[1002]),    .x1_imag(x_imag[1002]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[350]),    .X0_imag(y_imag[350]),
               .X1_real(y_real[351]),    .X1_imag(y_imag[351])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly176 (
               .x0_real(x_real[26]),    .x0_imag(x_imag[26]),
               .x1_real(x_real[538]),    .x1_imag(x_imag[538]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[352]),    .X0_imag(y_imag[352]),
               .X1_real(y_real[353]),    .X1_imag(y_imag[353])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly177 (
               .x0_real(x_real[282]),    .x0_imag(x_imag[282]),
               .x1_real(x_real[794]),    .x1_imag(x_imag[794]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[354]),    .X0_imag(y_imag[354]),
               .X1_real(y_real[355]),    .X1_imag(y_imag[355])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly178 (
               .x0_real(x_real[154]),    .x0_imag(x_imag[154]),
               .x1_real(x_real[666]),    .x1_imag(x_imag[666]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[356]),    .X0_imag(y_imag[356]),
               .X1_real(y_real[357]),    .X1_imag(y_imag[357])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly179 (
               .x0_real(x_real[410]),    .x0_imag(x_imag[410]),
               .x1_real(x_real[922]),    .x1_imag(x_imag[922]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[358]),    .X0_imag(y_imag[358]),
               .X1_real(y_real[359]),    .X1_imag(y_imag[359])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly180 (
               .x0_real(x_real[90]),    .x0_imag(x_imag[90]),
               .x1_real(x_real[602]),    .x1_imag(x_imag[602]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[360]),    .X0_imag(y_imag[360]),
               .X1_real(y_real[361]),    .X1_imag(y_imag[361])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly181 (
               .x0_real(x_real[346]),    .x0_imag(x_imag[346]),
               .x1_real(x_real[858]),    .x1_imag(x_imag[858]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[362]),    .X0_imag(y_imag[362]),
               .X1_real(y_real[363]),    .X1_imag(y_imag[363])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly182 (
               .x0_real(x_real[218]),    .x0_imag(x_imag[218]),
               .x1_real(x_real[730]),    .x1_imag(x_imag[730]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[364]),    .X0_imag(y_imag[364]),
               .X1_real(y_real[365]),    .X1_imag(y_imag[365])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly183 (
               .x0_real(x_real[474]),    .x0_imag(x_imag[474]),
               .x1_real(x_real[986]),    .x1_imag(x_imag[986]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[366]),    .X0_imag(y_imag[366]),
               .X1_real(y_real[367]),    .X1_imag(y_imag[367])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly184 (
               .x0_real(x_real[58]),    .x0_imag(x_imag[58]),
               .x1_real(x_real[570]),    .x1_imag(x_imag[570]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[368]),    .X0_imag(y_imag[368]),
               .X1_real(y_real[369]),    .X1_imag(y_imag[369])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly185 (
               .x0_real(x_real[314]),    .x0_imag(x_imag[314]),
               .x1_real(x_real[826]),    .x1_imag(x_imag[826]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[370]),    .X0_imag(y_imag[370]),
               .X1_real(y_real[371]),    .X1_imag(y_imag[371])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly186 (
               .x0_real(x_real[186]),    .x0_imag(x_imag[186]),
               .x1_real(x_real[698]),    .x1_imag(x_imag[698]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[372]),    .X0_imag(y_imag[372]),
               .X1_real(y_real[373]),    .X1_imag(y_imag[373])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly187 (
               .x0_real(x_real[442]),    .x0_imag(x_imag[442]),
               .x1_real(x_real[954]),    .x1_imag(x_imag[954]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[374]),    .X0_imag(y_imag[374]),
               .X1_real(y_real[375]),    .X1_imag(y_imag[375])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly188 (
               .x0_real(x_real[122]),    .x0_imag(x_imag[122]),
               .x1_real(x_real[634]),    .x1_imag(x_imag[634]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[376]),    .X0_imag(y_imag[376]),
               .X1_real(y_real[377]),    .X1_imag(y_imag[377])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly189 (
               .x0_real(x_real[378]),    .x0_imag(x_imag[378]),
               .x1_real(x_real[890]),    .x1_imag(x_imag[890]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[378]),    .X0_imag(y_imag[378]),
               .X1_real(y_real[379]),    .X1_imag(y_imag[379])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly190 (
               .x0_real(x_real[250]),    .x0_imag(x_imag[250]),
               .x1_real(x_real[762]),    .x1_imag(x_imag[762]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[380]),    .X0_imag(y_imag[380]),
               .X1_real(y_real[381]),    .X1_imag(y_imag[381])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly191 (
               .x0_real(x_real[506]),    .x0_imag(x_imag[506]),
               .x1_real(x_real[1018]),    .x1_imag(x_imag[1018]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[382]),    .X0_imag(y_imag[382]),
               .X1_real(y_real[383]),    .X1_imag(y_imag[383])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly192 (
               .x0_real(x_real[6]),    .x0_imag(x_imag[6]),
               .x1_real(x_real[518]),    .x1_imag(x_imag[518]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[384]),    .X0_imag(y_imag[384]),
               .X1_real(y_real[385]),    .X1_imag(y_imag[385])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly193 (
               .x0_real(x_real[262]),    .x0_imag(x_imag[262]),
               .x1_real(x_real[774]),    .x1_imag(x_imag[774]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[386]),    .X0_imag(y_imag[386]),
               .X1_real(y_real[387]),    .X1_imag(y_imag[387])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly194 (
               .x0_real(x_real[134]),    .x0_imag(x_imag[134]),
               .x1_real(x_real[646]),    .x1_imag(x_imag[646]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[388]),    .X0_imag(y_imag[388]),
               .X1_real(y_real[389]),    .X1_imag(y_imag[389])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly195 (
               .x0_real(x_real[390]),    .x0_imag(x_imag[390]),
               .x1_real(x_real[902]),    .x1_imag(x_imag[902]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[390]),    .X0_imag(y_imag[390]),
               .X1_real(y_real[391]),    .X1_imag(y_imag[391])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly196 (
               .x0_real(x_real[70]),    .x0_imag(x_imag[70]),
               .x1_real(x_real[582]),    .x1_imag(x_imag[582]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[392]),    .X0_imag(y_imag[392]),
               .X1_real(y_real[393]),    .X1_imag(y_imag[393])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly197 (
               .x0_real(x_real[326]),    .x0_imag(x_imag[326]),
               .x1_real(x_real[838]),    .x1_imag(x_imag[838]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[394]),    .X0_imag(y_imag[394]),
               .X1_real(y_real[395]),    .X1_imag(y_imag[395])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly198 (
               .x0_real(x_real[198]),    .x0_imag(x_imag[198]),
               .x1_real(x_real[710]),    .x1_imag(x_imag[710]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[396]),    .X0_imag(y_imag[396]),
               .X1_real(y_real[397]),    .X1_imag(y_imag[397])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly199 (
               .x0_real(x_real[454]),    .x0_imag(x_imag[454]),
               .x1_real(x_real[966]),    .x1_imag(x_imag[966]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[398]),    .X0_imag(y_imag[398]),
               .X1_real(y_real[399]),    .X1_imag(y_imag[399])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly200 (
               .x0_real(x_real[38]),    .x0_imag(x_imag[38]),
               .x1_real(x_real[550]),    .x1_imag(x_imag[550]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[400]),    .X0_imag(y_imag[400]),
               .X1_real(y_real[401]),    .X1_imag(y_imag[401])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly201 (
               .x0_real(x_real[294]),    .x0_imag(x_imag[294]),
               .x1_real(x_real[806]),    .x1_imag(x_imag[806]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[402]),    .X0_imag(y_imag[402]),
               .X1_real(y_real[403]),    .X1_imag(y_imag[403])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly202 (
               .x0_real(x_real[166]),    .x0_imag(x_imag[166]),
               .x1_real(x_real[678]),    .x1_imag(x_imag[678]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[404]),    .X0_imag(y_imag[404]),
               .X1_real(y_real[405]),    .X1_imag(y_imag[405])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly203 (
               .x0_real(x_real[422]),    .x0_imag(x_imag[422]),
               .x1_real(x_real[934]),    .x1_imag(x_imag[934]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[406]),    .X0_imag(y_imag[406]),
               .X1_real(y_real[407]),    .X1_imag(y_imag[407])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly204 (
               .x0_real(x_real[102]),    .x0_imag(x_imag[102]),
               .x1_real(x_real[614]),    .x1_imag(x_imag[614]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[408]),    .X0_imag(y_imag[408]),
               .X1_real(y_real[409]),    .X1_imag(y_imag[409])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly205 (
               .x0_real(x_real[358]),    .x0_imag(x_imag[358]),
               .x1_real(x_real[870]),    .x1_imag(x_imag[870]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[410]),    .X0_imag(y_imag[410]),
               .X1_real(y_real[411]),    .X1_imag(y_imag[411])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly206 (
               .x0_real(x_real[230]),    .x0_imag(x_imag[230]),
               .x1_real(x_real[742]),    .x1_imag(x_imag[742]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[412]),    .X0_imag(y_imag[412]),
               .X1_real(y_real[413]),    .X1_imag(y_imag[413])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly207 (
               .x0_real(x_real[486]),    .x0_imag(x_imag[486]),
               .x1_real(x_real[998]),    .x1_imag(x_imag[998]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[414]),    .X0_imag(y_imag[414]),
               .X1_real(y_real[415]),    .X1_imag(y_imag[415])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly208 (
               .x0_real(x_real[22]),    .x0_imag(x_imag[22]),
               .x1_real(x_real[534]),    .x1_imag(x_imag[534]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[416]),    .X0_imag(y_imag[416]),
               .X1_real(y_real[417]),    .X1_imag(y_imag[417])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly209 (
               .x0_real(x_real[278]),    .x0_imag(x_imag[278]),
               .x1_real(x_real[790]),    .x1_imag(x_imag[790]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[418]),    .X0_imag(y_imag[418]),
               .X1_real(y_real[419]),    .X1_imag(y_imag[419])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly210 (
               .x0_real(x_real[150]),    .x0_imag(x_imag[150]),
               .x1_real(x_real[662]),    .x1_imag(x_imag[662]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[420]),    .X0_imag(y_imag[420]),
               .X1_real(y_real[421]),    .X1_imag(y_imag[421])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly211 (
               .x0_real(x_real[406]),    .x0_imag(x_imag[406]),
               .x1_real(x_real[918]),    .x1_imag(x_imag[918]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[422]),    .X0_imag(y_imag[422]),
               .X1_real(y_real[423]),    .X1_imag(y_imag[423])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly212 (
               .x0_real(x_real[86]),    .x0_imag(x_imag[86]),
               .x1_real(x_real[598]),    .x1_imag(x_imag[598]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[424]),    .X0_imag(y_imag[424]),
               .X1_real(y_real[425]),    .X1_imag(y_imag[425])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly213 (
               .x0_real(x_real[342]),    .x0_imag(x_imag[342]),
               .x1_real(x_real[854]),    .x1_imag(x_imag[854]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[426]),    .X0_imag(y_imag[426]),
               .X1_real(y_real[427]),    .X1_imag(y_imag[427])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly214 (
               .x0_real(x_real[214]),    .x0_imag(x_imag[214]),
               .x1_real(x_real[726]),    .x1_imag(x_imag[726]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[428]),    .X0_imag(y_imag[428]),
               .X1_real(y_real[429]),    .X1_imag(y_imag[429])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly215 (
               .x0_real(x_real[470]),    .x0_imag(x_imag[470]),
               .x1_real(x_real[982]),    .x1_imag(x_imag[982]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[430]),    .X0_imag(y_imag[430]),
               .X1_real(y_real[431]),    .X1_imag(y_imag[431])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly216 (
               .x0_real(x_real[54]),    .x0_imag(x_imag[54]),
               .x1_real(x_real[566]),    .x1_imag(x_imag[566]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[432]),    .X0_imag(y_imag[432]),
               .X1_real(y_real[433]),    .X1_imag(y_imag[433])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly217 (
               .x0_real(x_real[310]),    .x0_imag(x_imag[310]),
               .x1_real(x_real[822]),    .x1_imag(x_imag[822]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[434]),    .X0_imag(y_imag[434]),
               .X1_real(y_real[435]),    .X1_imag(y_imag[435])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly218 (
               .x0_real(x_real[182]),    .x0_imag(x_imag[182]),
               .x1_real(x_real[694]),    .x1_imag(x_imag[694]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[436]),    .X0_imag(y_imag[436]),
               .X1_real(y_real[437]),    .X1_imag(y_imag[437])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly219 (
               .x0_real(x_real[438]),    .x0_imag(x_imag[438]),
               .x1_real(x_real[950]),    .x1_imag(x_imag[950]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[438]),    .X0_imag(y_imag[438]),
               .X1_real(y_real[439]),    .X1_imag(y_imag[439])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly220 (
               .x0_real(x_real[118]),    .x0_imag(x_imag[118]),
               .x1_real(x_real[630]),    .x1_imag(x_imag[630]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[440]),    .X0_imag(y_imag[440]),
               .X1_real(y_real[441]),    .X1_imag(y_imag[441])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly221 (
               .x0_real(x_real[374]),    .x0_imag(x_imag[374]),
               .x1_real(x_real[886]),    .x1_imag(x_imag[886]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[442]),    .X0_imag(y_imag[442]),
               .X1_real(y_real[443]),    .X1_imag(y_imag[443])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly222 (
               .x0_real(x_real[246]),    .x0_imag(x_imag[246]),
               .x1_real(x_real[758]),    .x1_imag(x_imag[758]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[444]),    .X0_imag(y_imag[444]),
               .X1_real(y_real[445]),    .X1_imag(y_imag[445])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly223 (
               .x0_real(x_real[502]),    .x0_imag(x_imag[502]),
               .x1_real(x_real[1014]),    .x1_imag(x_imag[1014]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[446]),    .X0_imag(y_imag[446]),
               .X1_real(y_real[447]),    .X1_imag(y_imag[447])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly224 (
               .x0_real(x_real[14]),    .x0_imag(x_imag[14]),
               .x1_real(x_real[526]),    .x1_imag(x_imag[526]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[448]),    .X0_imag(y_imag[448]),
               .X1_real(y_real[449]),    .X1_imag(y_imag[449])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly225 (
               .x0_real(x_real[270]),    .x0_imag(x_imag[270]),
               .x1_real(x_real[782]),    .x1_imag(x_imag[782]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[450]),    .X0_imag(y_imag[450]),
               .X1_real(y_real[451]),    .X1_imag(y_imag[451])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly226 (
               .x0_real(x_real[142]),    .x0_imag(x_imag[142]),
               .x1_real(x_real[654]),    .x1_imag(x_imag[654]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[452]),    .X0_imag(y_imag[452]),
               .X1_real(y_real[453]),    .X1_imag(y_imag[453])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly227 (
               .x0_real(x_real[398]),    .x0_imag(x_imag[398]),
               .x1_real(x_real[910]),    .x1_imag(x_imag[910]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[454]),    .X0_imag(y_imag[454]),
               .X1_real(y_real[455]),    .X1_imag(y_imag[455])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly228 (
               .x0_real(x_real[78]),    .x0_imag(x_imag[78]),
               .x1_real(x_real[590]),    .x1_imag(x_imag[590]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[456]),    .X0_imag(y_imag[456]),
               .X1_real(y_real[457]),    .X1_imag(y_imag[457])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly229 (
               .x0_real(x_real[334]),    .x0_imag(x_imag[334]),
               .x1_real(x_real[846]),    .x1_imag(x_imag[846]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[458]),    .X0_imag(y_imag[458]),
               .X1_real(y_real[459]),    .X1_imag(y_imag[459])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly230 (
               .x0_real(x_real[206]),    .x0_imag(x_imag[206]),
               .x1_real(x_real[718]),    .x1_imag(x_imag[718]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[460]),    .X0_imag(y_imag[460]),
               .X1_real(y_real[461]),    .X1_imag(y_imag[461])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly231 (
               .x0_real(x_real[462]),    .x0_imag(x_imag[462]),
               .x1_real(x_real[974]),    .x1_imag(x_imag[974]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[462]),    .X0_imag(y_imag[462]),
               .X1_real(y_real[463]),    .X1_imag(y_imag[463])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly232 (
               .x0_real(x_real[46]),    .x0_imag(x_imag[46]),
               .x1_real(x_real[558]),    .x1_imag(x_imag[558]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[464]),    .X0_imag(y_imag[464]),
               .X1_real(y_real[465]),    .X1_imag(y_imag[465])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly233 (
               .x0_real(x_real[302]),    .x0_imag(x_imag[302]),
               .x1_real(x_real[814]),    .x1_imag(x_imag[814]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[466]),    .X0_imag(y_imag[466]),
               .X1_real(y_real[467]),    .X1_imag(y_imag[467])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly234 (
               .x0_real(x_real[174]),    .x0_imag(x_imag[174]),
               .x1_real(x_real[686]),    .x1_imag(x_imag[686]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[468]),    .X0_imag(y_imag[468]),
               .X1_real(y_real[469]),    .X1_imag(y_imag[469])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly235 (
               .x0_real(x_real[430]),    .x0_imag(x_imag[430]),
               .x1_real(x_real[942]),    .x1_imag(x_imag[942]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[470]),    .X0_imag(y_imag[470]),
               .X1_real(y_real[471]),    .X1_imag(y_imag[471])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly236 (
               .x0_real(x_real[110]),    .x0_imag(x_imag[110]),
               .x1_real(x_real[622]),    .x1_imag(x_imag[622]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[472]),    .X0_imag(y_imag[472]),
               .X1_real(y_real[473]),    .X1_imag(y_imag[473])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly237 (
               .x0_real(x_real[366]),    .x0_imag(x_imag[366]),
               .x1_real(x_real[878]),    .x1_imag(x_imag[878]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[474]),    .X0_imag(y_imag[474]),
               .X1_real(y_real[475]),    .X1_imag(y_imag[475])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly238 (
               .x0_real(x_real[238]),    .x0_imag(x_imag[238]),
               .x1_real(x_real[750]),    .x1_imag(x_imag[750]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[476]),    .X0_imag(y_imag[476]),
               .X1_real(y_real[477]),    .X1_imag(y_imag[477])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly239 (
               .x0_real(x_real[494]),    .x0_imag(x_imag[494]),
               .x1_real(x_real[1006]),    .x1_imag(x_imag[1006]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[478]),    .X0_imag(y_imag[478]),
               .X1_real(y_real[479]),    .X1_imag(y_imag[479])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly240 (
               .x0_real(x_real[30]),    .x0_imag(x_imag[30]),
               .x1_real(x_real[542]),    .x1_imag(x_imag[542]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[480]),    .X0_imag(y_imag[480]),
               .X1_real(y_real[481]),    .X1_imag(y_imag[481])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly241 (
               .x0_real(x_real[286]),    .x0_imag(x_imag[286]),
               .x1_real(x_real[798]),    .x1_imag(x_imag[798]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[482]),    .X0_imag(y_imag[482]),
               .X1_real(y_real[483]),    .X1_imag(y_imag[483])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly242 (
               .x0_real(x_real[158]),    .x0_imag(x_imag[158]),
               .x1_real(x_real[670]),    .x1_imag(x_imag[670]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[484]),    .X0_imag(y_imag[484]),
               .X1_real(y_real[485]),    .X1_imag(y_imag[485])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly243 (
               .x0_real(x_real[414]),    .x0_imag(x_imag[414]),
               .x1_real(x_real[926]),    .x1_imag(x_imag[926]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[486]),    .X0_imag(y_imag[486]),
               .X1_real(y_real[487]),    .X1_imag(y_imag[487])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly244 (
               .x0_real(x_real[94]),    .x0_imag(x_imag[94]),
               .x1_real(x_real[606]),    .x1_imag(x_imag[606]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[488]),    .X0_imag(y_imag[488]),
               .X1_real(y_real[489]),    .X1_imag(y_imag[489])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly245 (
               .x0_real(x_real[350]),    .x0_imag(x_imag[350]),
               .x1_real(x_real[862]),    .x1_imag(x_imag[862]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[490]),    .X0_imag(y_imag[490]),
               .X1_real(y_real[491]),    .X1_imag(y_imag[491])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly246 (
               .x0_real(x_real[222]),    .x0_imag(x_imag[222]),
               .x1_real(x_real[734]),    .x1_imag(x_imag[734]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[492]),    .X0_imag(y_imag[492]),
               .X1_real(y_real[493]),    .X1_imag(y_imag[493])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly247 (
               .x0_real(x_real[478]),    .x0_imag(x_imag[478]),
               .x1_real(x_real[990]),    .x1_imag(x_imag[990]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[494]),    .X0_imag(y_imag[494]),
               .X1_real(y_real[495]),    .X1_imag(y_imag[495])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly248 (
               .x0_real(x_real[62]),    .x0_imag(x_imag[62]),
               .x1_real(x_real[574]),    .x1_imag(x_imag[574]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[496]),    .X0_imag(y_imag[496]),
               .X1_real(y_real[497]),    .X1_imag(y_imag[497])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly249 (
               .x0_real(x_real[318]),    .x0_imag(x_imag[318]),
               .x1_real(x_real[830]),    .x1_imag(x_imag[830]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[498]),    .X0_imag(y_imag[498]),
               .X1_real(y_real[499]),    .X1_imag(y_imag[499])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly250 (
               .x0_real(x_real[190]),    .x0_imag(x_imag[190]),
               .x1_real(x_real[702]),    .x1_imag(x_imag[702]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[500]),    .X0_imag(y_imag[500]),
               .X1_real(y_real[501]),    .X1_imag(y_imag[501])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly251 (
               .x0_real(x_real[446]),    .x0_imag(x_imag[446]),
               .x1_real(x_real[958]),    .x1_imag(x_imag[958]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[502]),    .X0_imag(y_imag[502]),
               .X1_real(y_real[503]),    .X1_imag(y_imag[503])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly252 (
               .x0_real(x_real[126]),    .x0_imag(x_imag[126]),
               .x1_real(x_real[638]),    .x1_imag(x_imag[638]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[504]),    .X0_imag(y_imag[504]),
               .X1_real(y_real[505]),    .X1_imag(y_imag[505])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly253 (
               .x0_real(x_real[382]),    .x0_imag(x_imag[382]),
               .x1_real(x_real[894]),    .x1_imag(x_imag[894]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[506]),    .X0_imag(y_imag[506]),
               .X1_real(y_real[507]),    .X1_imag(y_imag[507])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly254 (
               .x0_real(x_real[254]),    .x0_imag(x_imag[254]),
               .x1_real(x_real[766]),    .x1_imag(x_imag[766]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[508]),    .X0_imag(y_imag[508]),
               .X1_real(y_real[509]),    .X1_imag(y_imag[509])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly255 (
               .x0_real(x_real[510]),    .x0_imag(x_imag[510]),
               .x1_real(x_real[1022]),    .x1_imag(x_imag[1022]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[510]),    .X0_imag(y_imag[510]),
               .X1_real(y_real[511]),    .X1_imag(y_imag[511])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly256 (
               .x0_real(x_real[1]),    .x0_imag(x_imag[1]),
               .x1_real(x_real[513]),    .x1_imag(x_imag[513]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[512]),    .X0_imag(y_imag[512]),
               .X1_real(y_real[513]),    .X1_imag(y_imag[513])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly257 (
               .x0_real(x_real[257]),    .x0_imag(x_imag[257]),
               .x1_real(x_real[769]),    .x1_imag(x_imag[769]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[514]),    .X0_imag(y_imag[514]),
               .X1_real(y_real[515]),    .X1_imag(y_imag[515])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly258 (
               .x0_real(x_real[129]),    .x0_imag(x_imag[129]),
               .x1_real(x_real[641]),    .x1_imag(x_imag[641]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[516]),    .X0_imag(y_imag[516]),
               .X1_real(y_real[517]),    .X1_imag(y_imag[517])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly259 (
               .x0_real(x_real[385]),    .x0_imag(x_imag[385]),
               .x1_real(x_real[897]),    .x1_imag(x_imag[897]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[518]),    .X0_imag(y_imag[518]),
               .X1_real(y_real[519]),    .X1_imag(y_imag[519])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly260 (
               .x0_real(x_real[65]),    .x0_imag(x_imag[65]),
               .x1_real(x_real[577]),    .x1_imag(x_imag[577]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[520]),    .X0_imag(y_imag[520]),
               .X1_real(y_real[521]),    .X1_imag(y_imag[521])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly261 (
               .x0_real(x_real[321]),    .x0_imag(x_imag[321]),
               .x1_real(x_real[833]),    .x1_imag(x_imag[833]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[522]),    .X0_imag(y_imag[522]),
               .X1_real(y_real[523]),    .X1_imag(y_imag[523])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly262 (
               .x0_real(x_real[193]),    .x0_imag(x_imag[193]),
               .x1_real(x_real[705]),    .x1_imag(x_imag[705]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[524]),    .X0_imag(y_imag[524]),
               .X1_real(y_real[525]),    .X1_imag(y_imag[525])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly263 (
               .x0_real(x_real[449]),    .x0_imag(x_imag[449]),
               .x1_real(x_real[961]),    .x1_imag(x_imag[961]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[526]),    .X0_imag(y_imag[526]),
               .X1_real(y_real[527]),    .X1_imag(y_imag[527])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly264 (
               .x0_real(x_real[33]),    .x0_imag(x_imag[33]),
               .x1_real(x_real[545]),    .x1_imag(x_imag[545]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[528]),    .X0_imag(y_imag[528]),
               .X1_real(y_real[529]),    .X1_imag(y_imag[529])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly265 (
               .x0_real(x_real[289]),    .x0_imag(x_imag[289]),
               .x1_real(x_real[801]),    .x1_imag(x_imag[801]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[530]),    .X0_imag(y_imag[530]),
               .X1_real(y_real[531]),    .X1_imag(y_imag[531])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly266 (
               .x0_real(x_real[161]),    .x0_imag(x_imag[161]),
               .x1_real(x_real[673]),    .x1_imag(x_imag[673]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[532]),    .X0_imag(y_imag[532]),
               .X1_real(y_real[533]),    .X1_imag(y_imag[533])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly267 (
               .x0_real(x_real[417]),    .x0_imag(x_imag[417]),
               .x1_real(x_real[929]),    .x1_imag(x_imag[929]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[534]),    .X0_imag(y_imag[534]),
               .X1_real(y_real[535]),    .X1_imag(y_imag[535])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly268 (
               .x0_real(x_real[97]),    .x0_imag(x_imag[97]),
               .x1_real(x_real[609]),    .x1_imag(x_imag[609]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[536]),    .X0_imag(y_imag[536]),
               .X1_real(y_real[537]),    .X1_imag(y_imag[537])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly269 (
               .x0_real(x_real[353]),    .x0_imag(x_imag[353]),
               .x1_real(x_real[865]),    .x1_imag(x_imag[865]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[538]),    .X0_imag(y_imag[538]),
               .X1_real(y_real[539]),    .X1_imag(y_imag[539])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly270 (
               .x0_real(x_real[225]),    .x0_imag(x_imag[225]),
               .x1_real(x_real[737]),    .x1_imag(x_imag[737]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[540]),    .X0_imag(y_imag[540]),
               .X1_real(y_real[541]),    .X1_imag(y_imag[541])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly271 (
               .x0_real(x_real[481]),    .x0_imag(x_imag[481]),
               .x1_real(x_real[993]),    .x1_imag(x_imag[993]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[542]),    .X0_imag(y_imag[542]),
               .X1_real(y_real[543]),    .X1_imag(y_imag[543])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly272 (
               .x0_real(x_real[17]),    .x0_imag(x_imag[17]),
               .x1_real(x_real[529]),    .x1_imag(x_imag[529]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[544]),    .X0_imag(y_imag[544]),
               .X1_real(y_real[545]),    .X1_imag(y_imag[545])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly273 (
               .x0_real(x_real[273]),    .x0_imag(x_imag[273]),
               .x1_real(x_real[785]),    .x1_imag(x_imag[785]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[546]),    .X0_imag(y_imag[546]),
               .X1_real(y_real[547]),    .X1_imag(y_imag[547])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly274 (
               .x0_real(x_real[145]),    .x0_imag(x_imag[145]),
               .x1_real(x_real[657]),    .x1_imag(x_imag[657]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[548]),    .X0_imag(y_imag[548]),
               .X1_real(y_real[549]),    .X1_imag(y_imag[549])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly275 (
               .x0_real(x_real[401]),    .x0_imag(x_imag[401]),
               .x1_real(x_real[913]),    .x1_imag(x_imag[913]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[550]),    .X0_imag(y_imag[550]),
               .X1_real(y_real[551]),    .X1_imag(y_imag[551])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly276 (
               .x0_real(x_real[81]),    .x0_imag(x_imag[81]),
               .x1_real(x_real[593]),    .x1_imag(x_imag[593]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[552]),    .X0_imag(y_imag[552]),
               .X1_real(y_real[553]),    .X1_imag(y_imag[553])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly277 (
               .x0_real(x_real[337]),    .x0_imag(x_imag[337]),
               .x1_real(x_real[849]),    .x1_imag(x_imag[849]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[554]),    .X0_imag(y_imag[554]),
               .X1_real(y_real[555]),    .X1_imag(y_imag[555])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly278 (
               .x0_real(x_real[209]),    .x0_imag(x_imag[209]),
               .x1_real(x_real[721]),    .x1_imag(x_imag[721]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[556]),    .X0_imag(y_imag[556]),
               .X1_real(y_real[557]),    .X1_imag(y_imag[557])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly279 (
               .x0_real(x_real[465]),    .x0_imag(x_imag[465]),
               .x1_real(x_real[977]),    .x1_imag(x_imag[977]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[558]),    .X0_imag(y_imag[558]),
               .X1_real(y_real[559]),    .X1_imag(y_imag[559])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly280 (
               .x0_real(x_real[49]),    .x0_imag(x_imag[49]),
               .x1_real(x_real[561]),    .x1_imag(x_imag[561]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[560]),    .X0_imag(y_imag[560]),
               .X1_real(y_real[561]),    .X1_imag(y_imag[561])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly281 (
               .x0_real(x_real[305]),    .x0_imag(x_imag[305]),
               .x1_real(x_real[817]),    .x1_imag(x_imag[817]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[562]),    .X0_imag(y_imag[562]),
               .X1_real(y_real[563]),    .X1_imag(y_imag[563])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly282 (
               .x0_real(x_real[177]),    .x0_imag(x_imag[177]),
               .x1_real(x_real[689]),    .x1_imag(x_imag[689]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[564]),    .X0_imag(y_imag[564]),
               .X1_real(y_real[565]),    .X1_imag(y_imag[565])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly283 (
               .x0_real(x_real[433]),    .x0_imag(x_imag[433]),
               .x1_real(x_real[945]),    .x1_imag(x_imag[945]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[566]),    .X0_imag(y_imag[566]),
               .X1_real(y_real[567]),    .X1_imag(y_imag[567])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly284 (
               .x0_real(x_real[113]),    .x0_imag(x_imag[113]),
               .x1_real(x_real[625]),    .x1_imag(x_imag[625]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[568]),    .X0_imag(y_imag[568]),
               .X1_real(y_real[569]),    .X1_imag(y_imag[569])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly285 (
               .x0_real(x_real[369]),    .x0_imag(x_imag[369]),
               .x1_real(x_real[881]),    .x1_imag(x_imag[881]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[570]),    .X0_imag(y_imag[570]),
               .X1_real(y_real[571]),    .X1_imag(y_imag[571])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly286 (
               .x0_real(x_real[241]),    .x0_imag(x_imag[241]),
               .x1_real(x_real[753]),    .x1_imag(x_imag[753]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[572]),    .X0_imag(y_imag[572]),
               .X1_real(y_real[573]),    .X1_imag(y_imag[573])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly287 (
               .x0_real(x_real[497]),    .x0_imag(x_imag[497]),
               .x1_real(x_real[1009]),    .x1_imag(x_imag[1009]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[574]),    .X0_imag(y_imag[574]),
               .X1_real(y_real[575]),    .X1_imag(y_imag[575])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly288 (
               .x0_real(x_real[9]),    .x0_imag(x_imag[9]),
               .x1_real(x_real[521]),    .x1_imag(x_imag[521]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[576]),    .X0_imag(y_imag[576]),
               .X1_real(y_real[577]),    .X1_imag(y_imag[577])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly289 (
               .x0_real(x_real[265]),    .x0_imag(x_imag[265]),
               .x1_real(x_real[777]),    .x1_imag(x_imag[777]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[578]),    .X0_imag(y_imag[578]),
               .X1_real(y_real[579]),    .X1_imag(y_imag[579])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly290 (
               .x0_real(x_real[137]),    .x0_imag(x_imag[137]),
               .x1_real(x_real[649]),    .x1_imag(x_imag[649]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[580]),    .X0_imag(y_imag[580]),
               .X1_real(y_real[581]),    .X1_imag(y_imag[581])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly291 (
               .x0_real(x_real[393]),    .x0_imag(x_imag[393]),
               .x1_real(x_real[905]),    .x1_imag(x_imag[905]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[582]),    .X0_imag(y_imag[582]),
               .X1_real(y_real[583]),    .X1_imag(y_imag[583])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly292 (
               .x0_real(x_real[73]),    .x0_imag(x_imag[73]),
               .x1_real(x_real[585]),    .x1_imag(x_imag[585]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[584]),    .X0_imag(y_imag[584]),
               .X1_real(y_real[585]),    .X1_imag(y_imag[585])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly293 (
               .x0_real(x_real[329]),    .x0_imag(x_imag[329]),
               .x1_real(x_real[841]),    .x1_imag(x_imag[841]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[586]),    .X0_imag(y_imag[586]),
               .X1_real(y_real[587]),    .X1_imag(y_imag[587])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly294 (
               .x0_real(x_real[201]),    .x0_imag(x_imag[201]),
               .x1_real(x_real[713]),    .x1_imag(x_imag[713]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[588]),    .X0_imag(y_imag[588]),
               .X1_real(y_real[589]),    .X1_imag(y_imag[589])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly295 (
               .x0_real(x_real[457]),    .x0_imag(x_imag[457]),
               .x1_real(x_real[969]),    .x1_imag(x_imag[969]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[590]),    .X0_imag(y_imag[590]),
               .X1_real(y_real[591]),    .X1_imag(y_imag[591])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly296 (
               .x0_real(x_real[41]),    .x0_imag(x_imag[41]),
               .x1_real(x_real[553]),    .x1_imag(x_imag[553]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[592]),    .X0_imag(y_imag[592]),
               .X1_real(y_real[593]),    .X1_imag(y_imag[593])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly297 (
               .x0_real(x_real[297]),    .x0_imag(x_imag[297]),
               .x1_real(x_real[809]),    .x1_imag(x_imag[809]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[594]),    .X0_imag(y_imag[594]),
               .X1_real(y_real[595]),    .X1_imag(y_imag[595])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly298 (
               .x0_real(x_real[169]),    .x0_imag(x_imag[169]),
               .x1_real(x_real[681]),    .x1_imag(x_imag[681]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[596]),    .X0_imag(y_imag[596]),
               .X1_real(y_real[597]),    .X1_imag(y_imag[597])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly299 (
               .x0_real(x_real[425]),    .x0_imag(x_imag[425]),
               .x1_real(x_real[937]),    .x1_imag(x_imag[937]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[598]),    .X0_imag(y_imag[598]),
               .X1_real(y_real[599]),    .X1_imag(y_imag[599])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly300 (
               .x0_real(x_real[105]),    .x0_imag(x_imag[105]),
               .x1_real(x_real[617]),    .x1_imag(x_imag[617]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[600]),    .X0_imag(y_imag[600]),
               .X1_real(y_real[601]),    .X1_imag(y_imag[601])
             );
             
        radix_2_bfly #(.WIDTH(16)) bfly301 (
               .x0_real(x_real[361]),    .x0_imag(x_imag[361]),
               .x1_real(x_real[873]),    .x1_imag(x_imag[873]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[602]),    .X0_imag(y_imag[602]),
               .X1_real(y_real[603]),    .X1_imag(y_imag[603])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly302 (
               .x0_real(x_real[233]),    .x0_imag(x_imag[233]),
               .x1_real(x_real[745]),    .x1_imag(x_imag[745]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[604]),    .X0_imag(y_imag[604]),
               .X1_real(y_real[605]),    .X1_imag(y_imag[605])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly303 (
               .x0_real(x_real[489]),    .x0_imag(x_imag[489]),
               .x1_real(x_real[1001]),    .x1_imag(x_imag[1001]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[606]),    .X0_imag(y_imag[606]),
               .X1_real(y_real[607]),    .X1_imag(y_imag[607])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly304 (
               .x0_real(x_real[25]),    .x0_imag(x_imag[25]),
               .x1_real(x_real[537]),    .x1_imag(x_imag[537]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[608]),    .X0_imag(y_imag[608]),
               .X1_real(y_real[609]),    .X1_imag(y_imag[609])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly305 (
               .x0_real(x_real[281]),    .x0_imag(x_imag[281]),
               .x1_real(x_real[793]),    .x1_imag(x_imag[793]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[610]),    .X0_imag(y_imag[610]),
               .X1_real(y_real[611]),    .X1_imag(y_imag[611])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly306 (
               .x0_real(x_real[153]),    .x0_imag(x_imag[153]),
               .x1_real(x_real[665]),    .x1_imag(x_imag[665]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[612]),    .X0_imag(y_imag[612]),
               .X1_real(y_real[613]),    .X1_imag(y_imag[613])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly307 (
               .x0_real(x_real[409]),    .x0_imag(x_imag[409]),
               .x1_real(x_real[921]),    .x1_imag(x_imag[921]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[614]),    .X0_imag(y_imag[614]),
               .X1_real(y_real[615]),    .X1_imag(y_imag[615])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly308 (
               .x0_real(x_real[89]),    .x0_imag(x_imag[89]),
               .x1_real(x_real[601]),    .x1_imag(x_imag[601]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[616]),    .X0_imag(y_imag[616]),
               .X1_real(y_real[617]),    .X1_imag(y_imag[617])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly309 (
               .x0_real(x_real[345]),    .x0_imag(x_imag[345]),
               .x1_real(x_real[857]),    .x1_imag(x_imag[857]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[618]),    .X0_imag(y_imag[618]),
               .X1_real(y_real[619]),    .X1_imag(y_imag[619])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly310 (
               .x0_real(x_real[217]),    .x0_imag(x_imag[217]),
               .x1_real(x_real[729]),    .x1_imag(x_imag[729]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[620]),    .X0_imag(y_imag[620]),
               .X1_real(y_real[621]),    .X1_imag(y_imag[621])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly311 (
               .x0_real(x_real[473]),    .x0_imag(x_imag[473]),
               .x1_real(x_real[985]),    .x1_imag(x_imag[985]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[622]),    .X0_imag(y_imag[622]),
               .X1_real(y_real[623]),    .X1_imag(y_imag[623])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly312 (
               .x0_real(x_real[57]),    .x0_imag(x_imag[57]),
               .x1_real(x_real[569]),    .x1_imag(x_imag[569]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[624]),    .X0_imag(y_imag[624]),
               .X1_real(y_real[625]),    .X1_imag(y_imag[625])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly313 (
               .x0_real(x_real[313]),    .x0_imag(x_imag[313]),
               .x1_real(x_real[825]),    .x1_imag(x_imag[825]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[626]),    .X0_imag(y_imag[626]),
               .X1_real(y_real[627]),    .X1_imag(y_imag[627])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly314 (
               .x0_real(x_real[185]),    .x0_imag(x_imag[185]),
               .x1_real(x_real[697]),    .x1_imag(x_imag[697]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[628]),    .X0_imag(y_imag[628]),
               .X1_real(y_real[629]),    .X1_imag(y_imag[629])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly315 (
               .x0_real(x_real[441]),    .x0_imag(x_imag[441]),
               .x1_real(x_real[953]),    .x1_imag(x_imag[953]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[630]),    .X0_imag(y_imag[630]),
               .X1_real(y_real[631]),    .X1_imag(y_imag[631])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly316 (
               .x0_real(x_real[121]),    .x0_imag(x_imag[121]),
               .x1_real(x_real[633]),    .x1_imag(x_imag[633]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[632]),    .X0_imag(y_imag[632]),
               .X1_real(y_real[633]),    .X1_imag(y_imag[633])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly317 (
               .x0_real(x_real[377]),    .x0_imag(x_imag[377]),
               .x1_real(x_real[889]),    .x1_imag(x_imag[889]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[634]),    .X0_imag(y_imag[634]),
               .X1_real(y_real[635]),    .X1_imag(y_imag[635])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly318 (
               .x0_real(x_real[249]),    .x0_imag(x_imag[249]),
               .x1_real(x_real[761]),    .x1_imag(x_imag[761]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[636]),    .X0_imag(y_imag[636]),
               .X1_real(y_real[637]),    .X1_imag(y_imag[637])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly319 (
               .x0_real(x_real[505]),    .x0_imag(x_imag[505]),
               .x1_real(x_real[1017]),    .x1_imag(x_imag[1017]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[638]),    .X0_imag(y_imag[638]),
               .X1_real(y_real[639]),    .X1_imag(y_imag[639])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly320 (
               .x0_real(x_real[5]),    .x0_imag(x_imag[5]),
               .x1_real(x_real[517]),    .x1_imag(x_imag[517]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[640]),    .X0_imag(y_imag[640]),
               .X1_real(y_real[641]),    .X1_imag(y_imag[641])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly321 (
               .x0_real(x_real[261]),    .x0_imag(x_imag[261]),
               .x1_real(x_real[773]),    .x1_imag(x_imag[773]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[642]),    .X0_imag(y_imag[642]),
               .X1_real(y_real[643]),    .X1_imag(y_imag[643])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly322 (
               .x0_real(x_real[133]),    .x0_imag(x_imag[133]),
               .x1_real(x_real[645]),    .x1_imag(x_imag[645]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[644]),    .X0_imag(y_imag[644]),
               .X1_real(y_real[645]),    .X1_imag(y_imag[645])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly323 (
               .x0_real(x_real[389]),    .x0_imag(x_imag[389]),
               .x1_real(x_real[901]),    .x1_imag(x_imag[901]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[646]),    .X0_imag(y_imag[646]),
               .X1_real(y_real[647]),    .X1_imag(y_imag[647])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly324 (
               .x0_real(x_real[69]),    .x0_imag(x_imag[69]),
               .x1_real(x_real[581]),    .x1_imag(x_imag[581]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[648]),    .X0_imag(y_imag[648]),
               .X1_real(y_real[649]),    .X1_imag(y_imag[649])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly325 (
               .x0_real(x_real[325]),    .x0_imag(x_imag[325]),
               .x1_real(x_real[837]),    .x1_imag(x_imag[837]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[650]),    .X0_imag(y_imag[650]),
               .X1_real(y_real[651]),    .X1_imag(y_imag[651])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly326 (
               .x0_real(x_real[197]),    .x0_imag(x_imag[197]),
               .x1_real(x_real[709]),    .x1_imag(x_imag[709]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[652]),    .X0_imag(y_imag[652]),
               .X1_real(y_real[653]),    .X1_imag(y_imag[653])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly327 (
               .x0_real(x_real[453]),    .x0_imag(x_imag[453]),
               .x1_real(x_real[965]),    .x1_imag(x_imag[965]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[654]),    .X0_imag(y_imag[654]),
               .X1_real(y_real[655]),    .X1_imag(y_imag[655])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly328 (
               .x0_real(x_real[37]),    .x0_imag(x_imag[37]),
               .x1_real(x_real[549]),    .x1_imag(x_imag[549]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[656]),    .X0_imag(y_imag[656]),
               .X1_real(y_real[657]),    .X1_imag(y_imag[657])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly329 (
               .x0_real(x_real[293]),    .x0_imag(x_imag[293]),
               .x1_real(x_real[805]),    .x1_imag(x_imag[805]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[658]),    .X0_imag(y_imag[658]),
               .X1_real(y_real[659]),    .X1_imag(y_imag[659])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly330 (
               .x0_real(x_real[165]),    .x0_imag(x_imag[165]),
               .x1_real(x_real[677]),    .x1_imag(x_imag[677]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[660]),    .X0_imag(y_imag[660]),
               .X1_real(y_real[661]),    .X1_imag(y_imag[661])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly331 (
               .x0_real(x_real[421]),    .x0_imag(x_imag[421]),
               .x1_real(x_real[933]),    .x1_imag(x_imag[933]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[662]),    .X0_imag(y_imag[662]),
               .X1_real(y_real[663]),    .X1_imag(y_imag[663])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly332 (
               .x0_real(x_real[101]),    .x0_imag(x_imag[101]),
               .x1_real(x_real[613]),    .x1_imag(x_imag[613]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[664]),    .X0_imag(y_imag[664]),
               .X1_real(y_real[665]),    .X1_imag(y_imag[665])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly333 (
               .x0_real(x_real[357]),    .x0_imag(x_imag[357]),
               .x1_real(x_real[869]),    .x1_imag(x_imag[869]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[666]),    .X0_imag(y_imag[666]),
               .X1_real(y_real[667]),    .X1_imag(y_imag[667])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly334 (
               .x0_real(x_real[229]),    .x0_imag(x_imag[229]),
               .x1_real(x_real[741]),    .x1_imag(x_imag[741]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[668]),    .X0_imag(y_imag[668]),
               .X1_real(y_real[669]),    .X1_imag(y_imag[669])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly335 (
               .x0_real(x_real[485]),    .x0_imag(x_imag[485]),
               .x1_real(x_real[997]),    .x1_imag(x_imag[997]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[670]),    .X0_imag(y_imag[670]),
               .X1_real(y_real[671]),    .X1_imag(y_imag[671])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly336 (
               .x0_real(x_real[21]),    .x0_imag(x_imag[21]),
               .x1_real(x_real[533]),    .x1_imag(x_imag[533]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[672]),    .X0_imag(y_imag[672]),
               .X1_real(y_real[673]),    .X1_imag(y_imag[673])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly337 (
               .x0_real(x_real[277]),    .x0_imag(x_imag[277]),
               .x1_real(x_real[789]),    .x1_imag(x_imag[789]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[674]),    .X0_imag(y_imag[674]),
               .X1_real(y_real[675]),    .X1_imag(y_imag[675])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly338 (
               .x0_real(x_real[149]),    .x0_imag(x_imag[149]),
               .x1_real(x_real[661]),    .x1_imag(x_imag[661]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[676]),    .X0_imag(y_imag[676]),
               .X1_real(y_real[677]),    .X1_imag(y_imag[677])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly339 (
               .x0_real(x_real[405]),    .x0_imag(x_imag[405]),
               .x1_real(x_real[917]),    .x1_imag(x_imag[917]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[678]),    .X0_imag(y_imag[678]),
               .X1_real(y_real[679]),    .X1_imag(y_imag[679])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly340 (
               .x0_real(x_real[85]),    .x0_imag(x_imag[85]),
               .x1_real(x_real[597]),    .x1_imag(x_imag[597]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[680]),    .X0_imag(y_imag[680]),
               .X1_real(y_real[681]),    .X1_imag(y_imag[681])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly341 (
               .x0_real(x_real[341]),    .x0_imag(x_imag[341]),
               .x1_real(x_real[853]),    .x1_imag(x_imag[853]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[682]),    .X0_imag(y_imag[682]),
               .X1_real(y_real[683]),    .X1_imag(y_imag[683])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly342 (
               .x0_real(x_real[213]),    .x0_imag(x_imag[213]),
               .x1_real(x_real[725]),    .x1_imag(x_imag[725]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[684]),    .X0_imag(y_imag[684]),
               .X1_real(y_real[685]),    .X1_imag(y_imag[685])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly343 (
               .x0_real(x_real[469]),    .x0_imag(x_imag[469]),
               .x1_real(x_real[981]),    .x1_imag(x_imag[981]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[686]),    .X0_imag(y_imag[686]),
               .X1_real(y_real[687]),    .X1_imag(y_imag[687])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly344 (
               .x0_real(x_real[53]),    .x0_imag(x_imag[53]),
               .x1_real(x_real[565]),    .x1_imag(x_imag[565]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[688]),    .X0_imag(y_imag[688]),
               .X1_real(y_real[689]),    .X1_imag(y_imag[689])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly345 (
               .x0_real(x_real[309]),    .x0_imag(x_imag[309]),
               .x1_real(x_real[821]),    .x1_imag(x_imag[821]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[690]),    .X0_imag(y_imag[690]),
               .X1_real(y_real[691]),    .X1_imag(y_imag[691])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly346 (
               .x0_real(x_real[181]),    .x0_imag(x_imag[181]),
               .x1_real(x_real[693]),    .x1_imag(x_imag[693]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[692]),    .X0_imag(y_imag[692]),
               .X1_real(y_real[693]),    .X1_imag(y_imag[693])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly347 (
               .x0_real(x_real[437]),    .x0_imag(x_imag[437]),
               .x1_real(x_real[949]),    .x1_imag(x_imag[949]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[694]),    .X0_imag(y_imag[694]),
               .X1_real(y_real[695]),    .X1_imag(y_imag[695])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly348 (
               .x0_real(x_real[117]),    .x0_imag(x_imag[117]),
               .x1_real(x_real[629]),    .x1_imag(x_imag[629]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[696]),    .X0_imag(y_imag[696]),
               .X1_real(y_real[697]),    .X1_imag(y_imag[697])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly349 (
               .x0_real(x_real[373]),    .x0_imag(x_imag[373]),
               .x1_real(x_real[885]),    .x1_imag(x_imag[885]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[698]),    .X0_imag(y_imag[698]),
               .X1_real(y_real[699]),    .X1_imag(y_imag[699])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly350 (
               .x0_real(x_real[245]),    .x0_imag(x_imag[245]),
               .x1_real(x_real[757]),    .x1_imag(x_imag[757]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[700]),    .X0_imag(y_imag[700]),
               .X1_real(y_real[701]),    .X1_imag(y_imag[701])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly351 (
               .x0_real(x_real[501]),    .x0_imag(x_imag[501]),
               .x1_real(x_real[1013]),    .x1_imag(x_imag[1013]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[702]),    .X0_imag(y_imag[702]),
               .X1_real(y_real[703]),    .X1_imag(y_imag[703])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly352 (
               .x0_real(x_real[13]),    .x0_imag(x_imag[13]),
               .x1_real(x_real[525]),    .x1_imag(x_imag[525]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[704]),    .X0_imag(y_imag[704]),
               .X1_real(y_real[705]),    .X1_imag(y_imag[705])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly353 (
               .x0_real(x_real[269]),    .x0_imag(x_imag[269]),
               .x1_real(x_real[781]),    .x1_imag(x_imag[781]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[706]),    .X0_imag(y_imag[706]),
               .X1_real(y_real[707]),    .X1_imag(y_imag[707])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly354 (
               .x0_real(x_real[141]),    .x0_imag(x_imag[141]),
               .x1_real(x_real[653]),    .x1_imag(x_imag[653]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[708]),    .X0_imag(y_imag[708]),
               .X1_real(y_real[709]),    .X1_imag(y_imag[709])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly355 (
               .x0_real(x_real[397]),    .x0_imag(x_imag[397]),
               .x1_real(x_real[909]),    .x1_imag(x_imag[909]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[710]),    .X0_imag(y_imag[710]),
               .X1_real(y_real[711]),    .X1_imag(y_imag[711])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly356 (
               .x0_real(x_real[77]),    .x0_imag(x_imag[77]),
               .x1_real(x_real[589]),    .x1_imag(x_imag[589]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[712]),    .X0_imag(y_imag[712]),
               .X1_real(y_real[713]),    .X1_imag(y_imag[713])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly357 (
               .x0_real(x_real[333]),    .x0_imag(x_imag[333]),
               .x1_real(x_real[845]),    .x1_imag(x_imag[845]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[714]),    .X0_imag(y_imag[714]),
               .X1_real(y_real[715]),    .X1_imag(y_imag[715])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly358 (
               .x0_real(x_real[205]),    .x0_imag(x_imag[205]),
               .x1_real(x_real[717]),    .x1_imag(x_imag[717]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[716]),    .X0_imag(y_imag[716]),
               .X1_real(y_real[717]),    .X1_imag(y_imag[717])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly359 (
               .x0_real(x_real[461]),    .x0_imag(x_imag[461]),
               .x1_real(x_real[973]),    .x1_imag(x_imag[973]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[718]),    .X0_imag(y_imag[718]),
               .X1_real(y_real[719]),    .X1_imag(y_imag[719])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly360 (
               .x0_real(x_real[45]),    .x0_imag(x_imag[45]),
               .x1_real(x_real[557]),    .x1_imag(x_imag[557]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[720]),    .X0_imag(y_imag[720]),
               .X1_real(y_real[721]),    .X1_imag(y_imag[721])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly361 (
               .x0_real(x_real[301]),    .x0_imag(x_imag[301]),
               .x1_real(x_real[813]),    .x1_imag(x_imag[813]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[722]),    .X0_imag(y_imag[722]),
               .X1_real(y_real[723]),    .X1_imag(y_imag[723])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly362 (
               .x0_real(x_real[173]),    .x0_imag(x_imag[173]),
               .x1_real(x_real[685]),    .x1_imag(x_imag[685]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[724]),    .X0_imag(y_imag[724]),
               .X1_real(y_real[725]),    .X1_imag(y_imag[725])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly363 (
               .x0_real(x_real[429]),    .x0_imag(x_imag[429]),
               .x1_real(x_real[941]),    .x1_imag(x_imag[941]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[726]),    .X0_imag(y_imag[726]),
               .X1_real(y_real[727]),    .X1_imag(y_imag[727])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly364 (
               .x0_real(x_real[109]),    .x0_imag(x_imag[109]),
               .x1_real(x_real[621]),    .x1_imag(x_imag[621]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[728]),    .X0_imag(y_imag[728]),
               .X1_real(y_real[729]),    .X1_imag(y_imag[729])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly365 (
               .x0_real(x_real[365]),    .x0_imag(x_imag[365]),
               .x1_real(x_real[877]),    .x1_imag(x_imag[877]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[730]),    .X0_imag(y_imag[730]),
               .X1_real(y_real[731]),    .X1_imag(y_imag[731])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly366 (
               .x0_real(x_real[237]),    .x0_imag(x_imag[237]),
               .x1_real(x_real[749]),    .x1_imag(x_imag[749]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[732]),    .X0_imag(y_imag[732]),
               .X1_real(y_real[733]),    .X1_imag(y_imag[733])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly367 (
               .x0_real(x_real[493]),    .x0_imag(x_imag[493]),
               .x1_real(x_real[1005]),    .x1_imag(x_imag[1005]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[734]),    .X0_imag(y_imag[734]),
               .X1_real(y_real[735]),    .X1_imag(y_imag[735])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly368 (
               .x0_real(x_real[29]),    .x0_imag(x_imag[29]),
               .x1_real(x_real[541]),    .x1_imag(x_imag[541]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[736]),    .X0_imag(y_imag[736]),
               .X1_real(y_real[737]),    .X1_imag(y_imag[737])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly369 (
               .x0_real(x_real[285]),    .x0_imag(x_imag[285]),
               .x1_real(x_real[797]),    .x1_imag(x_imag[797]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[738]),    .X0_imag(y_imag[738]),
               .X1_real(y_real[739]),    .X1_imag(y_imag[739])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly370 (
               .x0_real(x_real[157]),    .x0_imag(x_imag[157]),
               .x1_real(x_real[669]),    .x1_imag(x_imag[669]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[740]),    .X0_imag(y_imag[740]),
               .X1_real(y_real[741]),    .X1_imag(y_imag[741])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly371 (
               .x0_real(x_real[413]),    .x0_imag(x_imag[413]),
               .x1_real(x_real[925]),    .x1_imag(x_imag[925]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[742]),    .X0_imag(y_imag[742]),
               .X1_real(y_real[743]),    .X1_imag(y_imag[743])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly372 (
               .x0_real(x_real[93]),    .x0_imag(x_imag[93]),
               .x1_real(x_real[605]),    .x1_imag(x_imag[605]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[744]),    .X0_imag(y_imag[744]),
               .X1_real(y_real[745]),    .X1_imag(y_imag[745])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly373 (
               .x0_real(x_real[349]),    .x0_imag(x_imag[349]),
               .x1_real(x_real[861]),    .x1_imag(x_imag[861]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[746]),    .X0_imag(y_imag[746]),
               .X1_real(y_real[747]),    .X1_imag(y_imag[747])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly374 (
               .x0_real(x_real[221]),    .x0_imag(x_imag[221]),
               .x1_real(x_real[733]),    .x1_imag(x_imag[733]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[748]),    .X0_imag(y_imag[748]),
               .X1_real(y_real[749]),    .X1_imag(y_imag[749])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly375 (
               .x0_real(x_real[477]),    .x0_imag(x_imag[477]),
               .x1_real(x_real[989]),    .x1_imag(x_imag[989]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[750]),    .X0_imag(y_imag[750]),
               .X1_real(y_real[751]),    .X1_imag(y_imag[751])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly376 (
               .x0_real(x_real[61]),    .x0_imag(x_imag[61]),
               .x1_real(x_real[573]),    .x1_imag(x_imag[573]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[752]),    .X0_imag(y_imag[752]),
               .X1_real(y_real[753]),    .X1_imag(y_imag[753])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly377 (
               .x0_real(x_real[317]),    .x0_imag(x_imag[317]),
               .x1_real(x_real[829]),    .x1_imag(x_imag[829]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[754]),    .X0_imag(y_imag[754]),
               .X1_real(y_real[755]),    .X1_imag(y_imag[755])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly378 (
               .x0_real(x_real[189]),    .x0_imag(x_imag[189]),
               .x1_real(x_real[701]),    .x1_imag(x_imag[701]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[756]),    .X0_imag(y_imag[756]),
               .X1_real(y_real[757]),    .X1_imag(y_imag[757])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly379 (
               .x0_real(x_real[445]),    .x0_imag(x_imag[445]),
               .x1_real(x_real[957]),    .x1_imag(x_imag[957]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[758]),    .X0_imag(y_imag[758]),
               .X1_real(y_real[759]),    .X1_imag(y_imag[759])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly380 (
               .x0_real(x_real[125]),    .x0_imag(x_imag[125]),
               .x1_real(x_real[637]),    .x1_imag(x_imag[637]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[760]),    .X0_imag(y_imag[760]),
               .X1_real(y_real[761]),    .X1_imag(y_imag[761])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly381 (
               .x0_real(x_real[381]),    .x0_imag(x_imag[381]),
               .x1_real(x_real[893]),    .x1_imag(x_imag[893]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[762]),    .X0_imag(y_imag[762]),
               .X1_real(y_real[763]),    .X1_imag(y_imag[763])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly382 (
               .x0_real(x_real[253]),    .x0_imag(x_imag[253]),
               .x1_real(x_real[765]),    .x1_imag(x_imag[765]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[764]),    .X0_imag(y_imag[764]),
               .X1_real(y_real[765]),    .X1_imag(y_imag[765])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly383 (
               .x0_real(x_real[509]),    .x0_imag(x_imag[509]),
               .x1_real(x_real[1021]),    .x1_imag(x_imag[1021]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[766]),    .X0_imag(y_imag[766]),
               .X1_real(y_real[767]),    .X1_imag(y_imag[767])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly384 (
               .x0_real(x_real[3]),    .x0_imag(x_imag[3]),
               .x1_real(x_real[515]),    .x1_imag(x_imag[515]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[768]),    .X0_imag(y_imag[768]),
               .X1_real(y_real[769]),    .X1_imag(y_imag[769])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly385 (
               .x0_real(x_real[259]),    .x0_imag(x_imag[259]),
               .x1_real(x_real[771]),    .x1_imag(x_imag[771]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[770]),    .X0_imag(y_imag[770]),
               .X1_real(y_real[771]),    .X1_imag(y_imag[771])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly386 (
               .x0_real(x_real[131]),    .x0_imag(x_imag[131]),
               .x1_real(x_real[643]),    .x1_imag(x_imag[643]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[772]),    .X0_imag(y_imag[772]),
               .X1_real(y_real[773]),    .X1_imag(y_imag[773])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly387 (
               .x0_real(x_real[387]),    .x0_imag(x_imag[387]),
               .x1_real(x_real[899]),    .x1_imag(x_imag[899]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[774]),    .X0_imag(y_imag[774]),
               .X1_real(y_real[775]),    .X1_imag(y_imag[775])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly388 (
               .x0_real(x_real[67]),    .x0_imag(x_imag[67]),
               .x1_real(x_real[579]),    .x1_imag(x_imag[579]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[776]),    .X0_imag(y_imag[776]),
               .X1_real(y_real[777]),    .X1_imag(y_imag[777])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly389 (
               .x0_real(x_real[323]),    .x0_imag(x_imag[323]),
               .x1_real(x_real[835]),    .x1_imag(x_imag[835]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[778]),    .X0_imag(y_imag[778]),
               .X1_real(y_real[779]),    .X1_imag(y_imag[779])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly390 (
               .x0_real(x_real[195]),    .x0_imag(x_imag[195]),
               .x1_real(x_real[707]),    .x1_imag(x_imag[707]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[780]),    .X0_imag(y_imag[780]),
               .X1_real(y_real[781]),    .X1_imag(y_imag[781])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly391 (
               .x0_real(x_real[451]),    .x0_imag(x_imag[451]),
               .x1_real(x_real[963]),    .x1_imag(x_imag[963]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[782]),    .X0_imag(y_imag[782]),
               .X1_real(y_real[783]),    .X1_imag(y_imag[783])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly392 (
               .x0_real(x_real[35]),    .x0_imag(x_imag[35]),
               .x1_real(x_real[547]),    .x1_imag(x_imag[547]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[784]),    .X0_imag(y_imag[784]),
               .X1_real(y_real[785]),    .X1_imag(y_imag[785])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly393 (
               .x0_real(x_real[291]),    .x0_imag(x_imag[291]),
               .x1_real(x_real[803]),    .x1_imag(x_imag[803]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[786]),    .X0_imag(y_imag[786]),
               .X1_real(y_real[787]),    .X1_imag(y_imag[787])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly394 (
               .x0_real(x_real[163]),    .x0_imag(x_imag[163]),
               .x1_real(x_real[675]),    .x1_imag(x_imag[675]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[788]),    .X0_imag(y_imag[788]),
               .X1_real(y_real[789]),    .X1_imag(y_imag[789])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly395 (
               .x0_real(x_real[419]),    .x0_imag(x_imag[419]),
               .x1_real(x_real[931]),    .x1_imag(x_imag[931]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[790]),    .X0_imag(y_imag[790]),
               .X1_real(y_real[791]),    .X1_imag(y_imag[791])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly396 (
               .x0_real(x_real[99]),    .x0_imag(x_imag[99]),
               .x1_real(x_real[611]),    .x1_imag(x_imag[611]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[792]),    .X0_imag(y_imag[792]),
               .X1_real(y_real[793]),    .X1_imag(y_imag[793])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly397 (
               .x0_real(x_real[355]),    .x0_imag(x_imag[355]),
               .x1_real(x_real[867]),    .x1_imag(x_imag[867]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[794]),    .X0_imag(y_imag[794]),
               .X1_real(y_real[795]),    .X1_imag(y_imag[795])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly398 (
               .x0_real(x_real[227]),    .x0_imag(x_imag[227]),
               .x1_real(x_real[739]),    .x1_imag(x_imag[739]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[796]),    .X0_imag(y_imag[796]),
               .X1_real(y_real[797]),    .X1_imag(y_imag[797])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly399 (
               .x0_real(x_real[483]),    .x0_imag(x_imag[483]),
               .x1_real(x_real[995]),    .x1_imag(x_imag[995]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[798]),    .X0_imag(y_imag[798]),
               .X1_real(y_real[799]),    .X1_imag(y_imag[799])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly400 (
               .x0_real(x_real[19]),    .x0_imag(x_imag[19]),
               .x1_real(x_real[531]),    .x1_imag(x_imag[531]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[800]),    .X0_imag(y_imag[800]),
               .X1_real(y_real[801]),    .X1_imag(y_imag[801])
             );
             
        radix_2_bfly #(.WIDTH(16)) bfly401 (
               .x0_real(x_real[275]),    .x0_imag(x_imag[275]),
               .x1_real(x_real[787]),    .x1_imag(x_imag[787]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[802]),    .X0_imag(y_imag[802]),
               .X1_real(y_real[803]),    .X1_imag(y_imag[803])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly402 (
               .x0_real(x_real[147]),    .x0_imag(x_imag[147]),
               .x1_real(x_real[659]),    .x1_imag(x_imag[659]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[804]),    .X0_imag(y_imag[804]),
               .X1_real(y_real[805]),    .X1_imag(y_imag[805])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly403 (
               .x0_real(x_real[403]),    .x0_imag(x_imag[403]),
               .x1_real(x_real[915]),    .x1_imag(x_imag[915]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[806]),    .X0_imag(y_imag[806]),
               .X1_real(y_real[807]),    .X1_imag(y_imag[807])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly404 (
               .x0_real(x_real[83]),    .x0_imag(x_imag[83]),
               .x1_real(x_real[595]),    .x1_imag(x_imag[595]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[808]),    .X0_imag(y_imag[808]),
               .X1_real(y_real[809]),    .X1_imag(y_imag[809])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly405 (
               .x0_real(x_real[339]),    .x0_imag(x_imag[339]),
               .x1_real(x_real[851]),    .x1_imag(x_imag[851]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[810]),    .X0_imag(y_imag[810]),
               .X1_real(y_real[811]),    .X1_imag(y_imag[811])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly406 (
               .x0_real(x_real[211]),    .x0_imag(x_imag[211]),
               .x1_real(x_real[723]),    .x1_imag(x_imag[723]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[812]),    .X0_imag(y_imag[812]),
               .X1_real(y_real[813]),    .X1_imag(y_imag[813])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly407 (
               .x0_real(x_real[467]),    .x0_imag(x_imag[467]),
               .x1_real(x_real[979]),    .x1_imag(x_imag[979]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[814]),    .X0_imag(y_imag[814]),
               .X1_real(y_real[815]),    .X1_imag(y_imag[815])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly408 (
               .x0_real(x_real[51]),    .x0_imag(x_imag[51]),
               .x1_real(x_real[563]),    .x1_imag(x_imag[563]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[816]),    .X0_imag(y_imag[816]),
               .X1_real(y_real[817]),    .X1_imag(y_imag[817])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly409 (
               .x0_real(x_real[307]),    .x0_imag(x_imag[307]),
               .x1_real(x_real[819]),    .x1_imag(x_imag[819]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[818]),    .X0_imag(y_imag[818]),
               .X1_real(y_real[819]),    .X1_imag(y_imag[819])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly410 (
               .x0_real(x_real[179]),    .x0_imag(x_imag[179]),
               .x1_real(x_real[691]),    .x1_imag(x_imag[691]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[820]),    .X0_imag(y_imag[820]),
               .X1_real(y_real[821]),    .X1_imag(y_imag[821])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly411 (
               .x0_real(x_real[435]),    .x0_imag(x_imag[435]),
               .x1_real(x_real[947]),    .x1_imag(x_imag[947]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[822]),    .X0_imag(y_imag[822]),
               .X1_real(y_real[823]),    .X1_imag(y_imag[823])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly412 (
               .x0_real(x_real[115]),    .x0_imag(x_imag[115]),
               .x1_real(x_real[627]),    .x1_imag(x_imag[627]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[824]),    .X0_imag(y_imag[824]),
               .X1_real(y_real[825]),    .X1_imag(y_imag[825])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly413 (
               .x0_real(x_real[371]),    .x0_imag(x_imag[371]),
               .x1_real(x_real[883]),    .x1_imag(x_imag[883]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[826]),    .X0_imag(y_imag[826]),
               .X1_real(y_real[827]),    .X1_imag(y_imag[827])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly414 (
               .x0_real(x_real[243]),    .x0_imag(x_imag[243]),
               .x1_real(x_real[755]),    .x1_imag(x_imag[755]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[828]),    .X0_imag(y_imag[828]),
               .X1_real(y_real[829]),    .X1_imag(y_imag[829])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly415 (
               .x0_real(x_real[499]),    .x0_imag(x_imag[499]),
               .x1_real(x_real[1011]),    .x1_imag(x_imag[1011]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[830]),    .X0_imag(y_imag[830]),
               .X1_real(y_real[831]),    .X1_imag(y_imag[831])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly416 (
               .x0_real(x_real[11]),    .x0_imag(x_imag[11]),
               .x1_real(x_real[523]),    .x1_imag(x_imag[523]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[832]),    .X0_imag(y_imag[832]),
               .X1_real(y_real[833]),    .X1_imag(y_imag[833])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly417 (
               .x0_real(x_real[267]),    .x0_imag(x_imag[267]),
               .x1_real(x_real[779]),    .x1_imag(x_imag[779]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[834]),    .X0_imag(y_imag[834]),
               .X1_real(y_real[835]),    .X1_imag(y_imag[835])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly418 (
               .x0_real(x_real[139]),    .x0_imag(x_imag[139]),
               .x1_real(x_real[651]),    .x1_imag(x_imag[651]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[836]),    .X0_imag(y_imag[836]),
               .X1_real(y_real[837]),    .X1_imag(y_imag[837])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly419 (
               .x0_real(x_real[395]),    .x0_imag(x_imag[395]),
               .x1_real(x_real[907]),    .x1_imag(x_imag[907]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[838]),    .X0_imag(y_imag[838]),
               .X1_real(y_real[839]),    .X1_imag(y_imag[839])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly420 (
               .x0_real(x_real[75]),    .x0_imag(x_imag[75]),
               .x1_real(x_real[587]),    .x1_imag(x_imag[587]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[840]),    .X0_imag(y_imag[840]),
               .X1_real(y_real[841]),    .X1_imag(y_imag[841])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly421 (
               .x0_real(x_real[331]),    .x0_imag(x_imag[331]),
               .x1_real(x_real[843]),    .x1_imag(x_imag[843]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[842]),    .X0_imag(y_imag[842]),
               .X1_real(y_real[843]),    .X1_imag(y_imag[843])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly422 (
               .x0_real(x_real[203]),    .x0_imag(x_imag[203]),
               .x1_real(x_real[715]),    .x1_imag(x_imag[715]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[844]),    .X0_imag(y_imag[844]),
               .X1_real(y_real[845]),    .X1_imag(y_imag[845])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly423 (
               .x0_real(x_real[459]),    .x0_imag(x_imag[459]),
               .x1_real(x_real[971]),    .x1_imag(x_imag[971]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[846]),    .X0_imag(y_imag[846]),
               .X1_real(y_real[847]),    .X1_imag(y_imag[847])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly424 (
               .x0_real(x_real[43]),    .x0_imag(x_imag[43]),
               .x1_real(x_real[555]),    .x1_imag(x_imag[555]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[848]),    .X0_imag(y_imag[848]),
               .X1_real(y_real[849]),    .X1_imag(y_imag[849])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly425 (
               .x0_real(x_real[299]),    .x0_imag(x_imag[299]),
               .x1_real(x_real[811]),    .x1_imag(x_imag[811]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[850]),    .X0_imag(y_imag[850]),
               .X1_real(y_real[851]),    .X1_imag(y_imag[851])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly426 (
               .x0_real(x_real[171]),    .x0_imag(x_imag[171]),
               .x1_real(x_real[683]),    .x1_imag(x_imag[683]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[852]),    .X0_imag(y_imag[852]),
               .X1_real(y_real[853]),    .X1_imag(y_imag[853])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly427 (
               .x0_real(x_real[427]),    .x0_imag(x_imag[427]),
               .x1_real(x_real[939]),    .x1_imag(x_imag[939]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[854]),    .X0_imag(y_imag[854]),
               .X1_real(y_real[855]),    .X1_imag(y_imag[855])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly428 (
               .x0_real(x_real[107]),    .x0_imag(x_imag[107]),
               .x1_real(x_real[619]),    .x1_imag(x_imag[619]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[856]),    .X0_imag(y_imag[856]),
               .X1_real(y_real[857]),    .X1_imag(y_imag[857])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly429 (
               .x0_real(x_real[363]),    .x0_imag(x_imag[363]),
               .x1_real(x_real[875]),    .x1_imag(x_imag[875]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[858]),    .X0_imag(y_imag[858]),
               .X1_real(y_real[859]),    .X1_imag(y_imag[859])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly430 (
               .x0_real(x_real[235]),    .x0_imag(x_imag[235]),
               .x1_real(x_real[747]),    .x1_imag(x_imag[747]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[860]),    .X0_imag(y_imag[860]),
               .X1_real(y_real[861]),    .X1_imag(y_imag[861])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly431 (
               .x0_real(x_real[491]),    .x0_imag(x_imag[491]),
               .x1_real(x_real[1003]),    .x1_imag(x_imag[1003]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[862]),    .X0_imag(y_imag[862]),
               .X1_real(y_real[863]),    .X1_imag(y_imag[863])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly432 (
               .x0_real(x_real[27]),    .x0_imag(x_imag[27]),
               .x1_real(x_real[539]),    .x1_imag(x_imag[539]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[864]),    .X0_imag(y_imag[864]),
               .X1_real(y_real[865]),    .X1_imag(y_imag[865])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly433 (
               .x0_real(x_real[283]),    .x0_imag(x_imag[283]),
               .x1_real(x_real[795]),    .x1_imag(x_imag[795]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[866]),    .X0_imag(y_imag[866]),
               .X1_real(y_real[867]),    .X1_imag(y_imag[867])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly434 (
               .x0_real(x_real[155]),    .x0_imag(x_imag[155]),
               .x1_real(x_real[667]),    .x1_imag(x_imag[667]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[868]),    .X0_imag(y_imag[868]),
               .X1_real(y_real[869]),    .X1_imag(y_imag[869])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly435 (
               .x0_real(x_real[411]),    .x0_imag(x_imag[411]),
               .x1_real(x_real[923]),    .x1_imag(x_imag[923]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[870]),    .X0_imag(y_imag[870]),
               .X1_real(y_real[871]),    .X1_imag(y_imag[871])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly436 (
               .x0_real(x_real[91]),    .x0_imag(x_imag[91]),
               .x1_real(x_real[603]),    .x1_imag(x_imag[603]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[872]),    .X0_imag(y_imag[872]),
               .X1_real(y_real[873]),    .X1_imag(y_imag[873])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly437 (
               .x0_real(x_real[347]),    .x0_imag(x_imag[347]),
               .x1_real(x_real[859]),    .x1_imag(x_imag[859]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[874]),    .X0_imag(y_imag[874]),
               .X1_real(y_real[875]),    .X1_imag(y_imag[875])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly438 (
               .x0_real(x_real[219]),    .x0_imag(x_imag[219]),
               .x1_real(x_real[731]),    .x1_imag(x_imag[731]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[876]),    .X0_imag(y_imag[876]),
               .X1_real(y_real[877]),    .X1_imag(y_imag[877])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly439 (
               .x0_real(x_real[475]),    .x0_imag(x_imag[475]),
               .x1_real(x_real[987]),    .x1_imag(x_imag[987]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[878]),    .X0_imag(y_imag[878]),
               .X1_real(y_real[879]),    .X1_imag(y_imag[879])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly440 (
               .x0_real(x_real[59]),    .x0_imag(x_imag[59]),
               .x1_real(x_real[571]),    .x1_imag(x_imag[571]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[880]),    .X0_imag(y_imag[880]),
               .X1_real(y_real[881]),    .X1_imag(y_imag[881])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly441 (
               .x0_real(x_real[315]),    .x0_imag(x_imag[315]),
               .x1_real(x_real[827]),    .x1_imag(x_imag[827]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[882]),    .X0_imag(y_imag[882]),
               .X1_real(y_real[883]),    .X1_imag(y_imag[883])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly442 (
               .x0_real(x_real[187]),    .x0_imag(x_imag[187]),
               .x1_real(x_real[699]),    .x1_imag(x_imag[699]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[884]),    .X0_imag(y_imag[884]),
               .X1_real(y_real[885]),    .X1_imag(y_imag[885])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly443 (
               .x0_real(x_real[443]),    .x0_imag(x_imag[443]),
               .x1_real(x_real[955]),    .x1_imag(x_imag[955]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[886]),    .X0_imag(y_imag[886]),
               .X1_real(y_real[887]),    .X1_imag(y_imag[887])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly444 (
               .x0_real(x_real[123]),    .x0_imag(x_imag[123]),
               .x1_real(x_real[635]),    .x1_imag(x_imag[635]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[888]),    .X0_imag(y_imag[888]),
               .X1_real(y_real[889]),    .X1_imag(y_imag[889])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly445 (
               .x0_real(x_real[379]),    .x0_imag(x_imag[379]),
               .x1_real(x_real[891]),    .x1_imag(x_imag[891]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[890]),    .X0_imag(y_imag[890]),
               .X1_real(y_real[891]),    .X1_imag(y_imag[891])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly446 (
               .x0_real(x_real[251]),    .x0_imag(x_imag[251]),
               .x1_real(x_real[763]),    .x1_imag(x_imag[763]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[892]),    .X0_imag(y_imag[892]),
               .X1_real(y_real[893]),    .X1_imag(y_imag[893])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly447 (
               .x0_real(x_real[507]),    .x0_imag(x_imag[507]),
               .x1_real(x_real[1019]),    .x1_imag(x_imag[1019]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[894]),    .X0_imag(y_imag[894]),
               .X1_real(y_real[895]),    .X1_imag(y_imag[895])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly448 (
               .x0_real(x_real[7]),    .x0_imag(x_imag[7]),
               .x1_real(x_real[519]),    .x1_imag(x_imag[519]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[896]),    .X0_imag(y_imag[896]),
               .X1_real(y_real[897]),    .X1_imag(y_imag[897])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly449 (
               .x0_real(x_real[263]),    .x0_imag(x_imag[263]),
               .x1_real(x_real[775]),    .x1_imag(x_imag[775]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[898]),    .X0_imag(y_imag[898]),
               .X1_real(y_real[899]),    .X1_imag(y_imag[899])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly450 (
               .x0_real(x_real[135]),    .x0_imag(x_imag[135]),
               .x1_real(x_real[647]),    .x1_imag(x_imag[647]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[900]),    .X0_imag(y_imag[900]),
               .X1_real(y_real[901]),    .X1_imag(y_imag[901])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly451 (
               .x0_real(x_real[391]),    .x0_imag(x_imag[391]),
               .x1_real(x_real[903]),    .x1_imag(x_imag[903]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[902]),    .X0_imag(y_imag[902]),
               .X1_real(y_real[903]),    .X1_imag(y_imag[903])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly452 (
               .x0_real(x_real[71]),    .x0_imag(x_imag[71]),
               .x1_real(x_real[583]),    .x1_imag(x_imag[583]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[904]),    .X0_imag(y_imag[904]),
               .X1_real(y_real[905]),    .X1_imag(y_imag[905])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly453 (
               .x0_real(x_real[327]),    .x0_imag(x_imag[327]),
               .x1_real(x_real[839]),    .x1_imag(x_imag[839]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[906]),    .X0_imag(y_imag[906]),
               .X1_real(y_real[907]),    .X1_imag(y_imag[907])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly454 (
               .x0_real(x_real[199]),    .x0_imag(x_imag[199]),
               .x1_real(x_real[711]),    .x1_imag(x_imag[711]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[908]),    .X0_imag(y_imag[908]),
               .X1_real(y_real[909]),    .X1_imag(y_imag[909])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly455 (
               .x0_real(x_real[455]),    .x0_imag(x_imag[455]),
               .x1_real(x_real[967]),    .x1_imag(x_imag[967]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[910]),    .X0_imag(y_imag[910]),
               .X1_real(y_real[911]),    .X1_imag(y_imag[911])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly456 (
               .x0_real(x_real[39]),    .x0_imag(x_imag[39]),
               .x1_real(x_real[551]),    .x1_imag(x_imag[551]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[912]),    .X0_imag(y_imag[912]),
               .X1_real(y_real[913]),    .X1_imag(y_imag[913])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly457 (
               .x0_real(x_real[295]),    .x0_imag(x_imag[295]),
               .x1_real(x_real[807]),    .x1_imag(x_imag[807]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[914]),    .X0_imag(y_imag[914]),
               .X1_real(y_real[915]),    .X1_imag(y_imag[915])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly458 (
               .x0_real(x_real[167]),    .x0_imag(x_imag[167]),
               .x1_real(x_real[679]),    .x1_imag(x_imag[679]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[916]),    .X0_imag(y_imag[916]),
               .X1_real(y_real[917]),    .X1_imag(y_imag[917])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly459 (
               .x0_real(x_real[423]),    .x0_imag(x_imag[423]),
               .x1_real(x_real[935]),    .x1_imag(x_imag[935]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[918]),    .X0_imag(y_imag[918]),
               .X1_real(y_real[919]),    .X1_imag(y_imag[919])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly460 (
               .x0_real(x_real[103]),    .x0_imag(x_imag[103]),
               .x1_real(x_real[615]),    .x1_imag(x_imag[615]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[920]),    .X0_imag(y_imag[920]),
               .X1_real(y_real[921]),    .X1_imag(y_imag[921])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly461 (
               .x0_real(x_real[359]),    .x0_imag(x_imag[359]),
               .x1_real(x_real[871]),    .x1_imag(x_imag[871]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[922]),    .X0_imag(y_imag[922]),
               .X1_real(y_real[923]),    .X1_imag(y_imag[923])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly462 (
               .x0_real(x_real[231]),    .x0_imag(x_imag[231]),
               .x1_real(x_real[743]),    .x1_imag(x_imag[743]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[924]),    .X0_imag(y_imag[924]),
               .X1_real(y_real[925]),    .X1_imag(y_imag[925])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly463 (
               .x0_real(x_real[487]),    .x0_imag(x_imag[487]),
               .x1_real(x_real[999]),    .x1_imag(x_imag[999]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[926]),    .X0_imag(y_imag[926]),
               .X1_real(y_real[927]),    .X1_imag(y_imag[927])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly464 (
               .x0_real(x_real[23]),    .x0_imag(x_imag[23]),
               .x1_real(x_real[535]),    .x1_imag(x_imag[535]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[928]),    .X0_imag(y_imag[928]),
               .X1_real(y_real[929]),    .X1_imag(y_imag[929])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly465 (
               .x0_real(x_real[279]),    .x0_imag(x_imag[279]),
               .x1_real(x_real[791]),    .x1_imag(x_imag[791]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[930]),    .X0_imag(y_imag[930]),
               .X1_real(y_real[931]),    .X1_imag(y_imag[931])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly466 (
               .x0_real(x_real[151]),    .x0_imag(x_imag[151]),
               .x1_real(x_real[663]),    .x1_imag(x_imag[663]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[932]),    .X0_imag(y_imag[932]),
               .X1_real(y_real[933]),    .X1_imag(y_imag[933])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly467 (
               .x0_real(x_real[407]),    .x0_imag(x_imag[407]),
               .x1_real(x_real[919]),    .x1_imag(x_imag[919]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[934]),    .X0_imag(y_imag[934]),
               .X1_real(y_real[935]),    .X1_imag(y_imag[935])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly468 (
               .x0_real(x_real[87]),    .x0_imag(x_imag[87]),
               .x1_real(x_real[599]),    .x1_imag(x_imag[599]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[936]),    .X0_imag(y_imag[936]),
               .X1_real(y_real[937]),    .X1_imag(y_imag[937])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly469 (
               .x0_real(x_real[343]),    .x0_imag(x_imag[343]),
               .x1_real(x_real[855]),    .x1_imag(x_imag[855]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[938]),    .X0_imag(y_imag[938]),
               .X1_real(y_real[939]),    .X1_imag(y_imag[939])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly470 (
               .x0_real(x_real[215]),    .x0_imag(x_imag[215]),
               .x1_real(x_real[727]),    .x1_imag(x_imag[727]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[940]),    .X0_imag(y_imag[940]),
               .X1_real(y_real[941]),    .X1_imag(y_imag[941])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly471 (
               .x0_real(x_real[471]),    .x0_imag(x_imag[471]),
               .x1_real(x_real[983]),    .x1_imag(x_imag[983]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[942]),    .X0_imag(y_imag[942]),
               .X1_real(y_real[943]),    .X1_imag(y_imag[943])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly472 (
               .x0_real(x_real[55]),    .x0_imag(x_imag[55]),
               .x1_real(x_real[567]),    .x1_imag(x_imag[567]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[944]),    .X0_imag(y_imag[944]),
               .X1_real(y_real[945]),    .X1_imag(y_imag[945])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly473 (
               .x0_real(x_real[311]),    .x0_imag(x_imag[311]),
               .x1_real(x_real[823]),    .x1_imag(x_imag[823]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[946]),    .X0_imag(y_imag[946]),
               .X1_real(y_real[947]),    .X1_imag(y_imag[947])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly474 (
               .x0_real(x_real[183]),    .x0_imag(x_imag[183]),
               .x1_real(x_real[695]),    .x1_imag(x_imag[695]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[948]),    .X0_imag(y_imag[948]),
               .X1_real(y_real[949]),    .X1_imag(y_imag[949])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly475 (
               .x0_real(x_real[439]),    .x0_imag(x_imag[439]),
               .x1_real(x_real[951]),    .x1_imag(x_imag[951]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[950]),    .X0_imag(y_imag[950]),
               .X1_real(y_real[951]),    .X1_imag(y_imag[951])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly476 (
               .x0_real(x_real[119]),    .x0_imag(x_imag[119]),
               .x1_real(x_real[631]),    .x1_imag(x_imag[631]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[952]),    .X0_imag(y_imag[952]),
               .X1_real(y_real[953]),    .X1_imag(y_imag[953])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly477 (
               .x0_real(x_real[375]),    .x0_imag(x_imag[375]),
               .x1_real(x_real[887]),    .x1_imag(x_imag[887]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[954]),    .X0_imag(y_imag[954]),
               .X1_real(y_real[955]),    .X1_imag(y_imag[955])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly478 (
               .x0_real(x_real[247]),    .x0_imag(x_imag[247]),
               .x1_real(x_real[759]),    .x1_imag(x_imag[759]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[956]),    .X0_imag(y_imag[956]),
               .X1_real(y_real[957]),    .X1_imag(y_imag[957])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly479 (
               .x0_real(x_real[503]),    .x0_imag(x_imag[503]),
               .x1_real(x_real[1015]),    .x1_imag(x_imag[1015]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[958]),    .X0_imag(y_imag[958]),
               .X1_real(y_real[959]),    .X1_imag(y_imag[959])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly480 (
               .x0_real(x_real[15]),    .x0_imag(x_imag[15]),
               .x1_real(x_real[527]),    .x1_imag(x_imag[527]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[960]),    .X0_imag(y_imag[960]),
               .X1_real(y_real[961]),    .X1_imag(y_imag[961])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly481 (
               .x0_real(x_real[271]),    .x0_imag(x_imag[271]),
               .x1_real(x_real[783]),    .x1_imag(x_imag[783]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[962]),    .X0_imag(y_imag[962]),
               .X1_real(y_real[963]),    .X1_imag(y_imag[963])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly482 (
               .x0_real(x_real[143]),    .x0_imag(x_imag[143]),
               .x1_real(x_real[655]),    .x1_imag(x_imag[655]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[964]),    .X0_imag(y_imag[964]),
               .X1_real(y_real[965]),    .X1_imag(y_imag[965])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly483 (
               .x0_real(x_real[399]),    .x0_imag(x_imag[399]),
               .x1_real(x_real[911]),    .x1_imag(x_imag[911]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[966]),    .X0_imag(y_imag[966]),
               .X1_real(y_real[967]),    .X1_imag(y_imag[967])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly484 (
               .x0_real(x_real[79]),    .x0_imag(x_imag[79]),
               .x1_real(x_real[591]),    .x1_imag(x_imag[591]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[968]),    .X0_imag(y_imag[968]),
               .X1_real(y_real[969]),    .X1_imag(y_imag[969])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly485 (
               .x0_real(x_real[335]),    .x0_imag(x_imag[335]),
               .x1_real(x_real[847]),    .x1_imag(x_imag[847]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[970]),    .X0_imag(y_imag[970]),
               .X1_real(y_real[971]),    .X1_imag(y_imag[971])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly486 (
               .x0_real(x_real[207]),    .x0_imag(x_imag[207]),
               .x1_real(x_real[719]),    .x1_imag(x_imag[719]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[972]),    .X0_imag(y_imag[972]),
               .X1_real(y_real[973]),    .X1_imag(y_imag[973])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly487 (
               .x0_real(x_real[463]),    .x0_imag(x_imag[463]),
               .x1_real(x_real[975]),    .x1_imag(x_imag[975]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[974]),    .X0_imag(y_imag[974]),
               .X1_real(y_real[975]),    .X1_imag(y_imag[975])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly488 (
               .x0_real(x_real[47]),    .x0_imag(x_imag[47]),
               .x1_real(x_real[559]),    .x1_imag(x_imag[559]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[976]),    .X0_imag(y_imag[976]),
               .X1_real(y_real[977]),    .X1_imag(y_imag[977])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly489 (
               .x0_real(x_real[303]),    .x0_imag(x_imag[303]),
               .x1_real(x_real[815]),    .x1_imag(x_imag[815]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[978]),    .X0_imag(y_imag[978]),
               .X1_real(y_real[979]),    .X1_imag(y_imag[979])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly490 (
               .x0_real(x_real[175]),    .x0_imag(x_imag[175]),
               .x1_real(x_real[687]),    .x1_imag(x_imag[687]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[980]),    .X0_imag(y_imag[980]),
               .X1_real(y_real[981]),    .X1_imag(y_imag[981])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly491 (
               .x0_real(x_real[431]),    .x0_imag(x_imag[431]),
               .x1_real(x_real[943]),    .x1_imag(x_imag[943]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[982]),    .X0_imag(y_imag[982]),
               .X1_real(y_real[983]),    .X1_imag(y_imag[983])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly492 (
               .x0_real(x_real[111]),    .x0_imag(x_imag[111]),
               .x1_real(x_real[623]),    .x1_imag(x_imag[623]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[984]),    .X0_imag(y_imag[984]),
               .X1_real(y_real[985]),    .X1_imag(y_imag[985])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly493 (
               .x0_real(x_real[367]),    .x0_imag(x_imag[367]),
               .x1_real(x_real[879]),    .x1_imag(x_imag[879]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[986]),    .X0_imag(y_imag[986]),
               .X1_real(y_real[987]),    .X1_imag(y_imag[987])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly494 (
               .x0_real(x_real[239]),    .x0_imag(x_imag[239]),
               .x1_real(x_real[751]),    .x1_imag(x_imag[751]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[988]),    .X0_imag(y_imag[988]),
               .X1_real(y_real[989]),    .X1_imag(y_imag[989])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly495 (
               .x0_real(x_real[495]),    .x0_imag(x_imag[495]),
               .x1_real(x_real[1007]),    .x1_imag(x_imag[1007]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[990]),    .X0_imag(y_imag[990]),
               .X1_real(y_real[991]),    .X1_imag(y_imag[991])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly496 (
               .x0_real(x_real[31]),    .x0_imag(x_imag[31]),
               .x1_real(x_real[543]),    .x1_imag(x_imag[543]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[992]),    .X0_imag(y_imag[992]),
               .X1_real(y_real[993]),    .X1_imag(y_imag[993])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly497 (
               .x0_real(x_real[287]),    .x0_imag(x_imag[287]),
               .x1_real(x_real[799]),    .x1_imag(x_imag[799]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[994]),    .X0_imag(y_imag[994]),
               .X1_real(y_real[995]),    .X1_imag(y_imag[995])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly498 (
               .x0_real(x_real[159]),    .x0_imag(x_imag[159]),
               .x1_real(x_real[671]),    .x1_imag(x_imag[671]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[996]),    .X0_imag(y_imag[996]),
               .X1_real(y_real[997]),    .X1_imag(y_imag[997])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly499 (
               .x0_real(x_real[415]),    .x0_imag(x_imag[415]),
               .x1_real(x_real[927]),    .x1_imag(x_imag[927]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[998]),    .X0_imag(y_imag[998]),
               .X1_real(y_real[999]),    .X1_imag(y_imag[999])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly500 (
               .x0_real(x_real[95]),    .x0_imag(x_imag[95]),
               .x1_real(x_real[607]),    .x1_imag(x_imag[607]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[1000]),    .X0_imag(y_imag[1000]),
               .X1_real(y_real[1001]),    .X1_imag(y_imag[1001])
             );
             
        radix_2_bfly #(.WIDTH(16)) bfly501 (
               .x0_real(x_real[351]),    .x0_imag(x_imag[351]),
               .x1_real(x_real[863]),    .x1_imag(x_imag[863]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[1002]),    .X0_imag(y_imag[1002]),
               .X1_real(y_real[1003]),    .X1_imag(y_imag[1003])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly502 (
               .x0_real(x_real[223]),    .x0_imag(x_imag[223]),
               .x1_real(x_real[735]),    .x1_imag(x_imag[735]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[1004]),    .X0_imag(y_imag[1004]),
               .X1_real(y_real[1005]),    .X1_imag(y_imag[1005])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly503 (
               .x0_real(x_real[479]),    .x0_imag(x_imag[479]),
               .x1_real(x_real[991]),    .x1_imag(x_imag[991]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[1006]),    .X0_imag(y_imag[1006]),
               .X1_real(y_real[1007]),    .X1_imag(y_imag[1007])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly504 (
               .x0_real(x_real[63]),    .x0_imag(x_imag[63]),
               .x1_real(x_real[575]),    .x1_imag(x_imag[575]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[1008]),    .X0_imag(y_imag[1008]),
               .X1_real(y_real[1009]),    .X1_imag(y_imag[1009])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly505 (
               .x0_real(x_real[319]),    .x0_imag(x_imag[319]),
               .x1_real(x_real[831]),    .x1_imag(x_imag[831]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[1010]),    .X0_imag(y_imag[1010]),
               .X1_real(y_real[1011]),    .X1_imag(y_imag[1011])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly506 (
               .x0_real(x_real[191]),    .x0_imag(x_imag[191]),
               .x1_real(x_real[703]),    .x1_imag(x_imag[703]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[1012]),    .X0_imag(y_imag[1012]),
               .X1_real(y_real[1013]),    .X1_imag(y_imag[1013])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly507 (
               .x0_real(x_real[447]),    .x0_imag(x_imag[447]),
               .x1_real(x_real[959]),    .x1_imag(x_imag[959]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[1014]),    .X0_imag(y_imag[1014]),
               .X1_real(y_real[1015]),    .X1_imag(y_imag[1015])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly508 (
               .x0_real(x_real[127]),    .x0_imag(x_imag[127]),
               .x1_real(x_real[639]),    .x1_imag(x_imag[639]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[1016]),    .X0_imag(y_imag[1016]),
               .X1_real(y_real[1017]),    .X1_imag(y_imag[1017])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly509 (
               .x0_real(x_real[383]),    .x0_imag(x_imag[383]),
               .x1_real(x_real[895]),    .x1_imag(x_imag[895]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[1018]),    .X0_imag(y_imag[1018]),
               .X1_real(y_real[1019]),    .X1_imag(y_imag[1019])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly510 (
               .x0_real(x_real[255]),    .x0_imag(x_imag[255]),
               .x1_real(x_real[767]),    .x1_imag(x_imag[767]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[1020]),    .X0_imag(y_imag[1020]),
               .X1_real(y_real[1021]),    .X1_imag(y_imag[1021])
             );
        
        radix_2_bfly #(.WIDTH(16)) bfly511 (
               .x0_real(x_real[511]),    .x0_imag(x_imag[511]),
               .x1_real(x_real[1023]),    .x1_imag(x_imag[1023]),
               .W_real(W1_real), .W_imag(W1_imag),
               .X0_real(y_real[1022]),    .X0_imag(y_imag[1022]),
               .X1_real(y_real[1023]),    .X1_imag(y_imag[1023])
             );




endmodule
