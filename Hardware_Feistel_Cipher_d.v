module Hardware_Feistel_Cipher_d(input Reset, input clk, input[63:0] plain_text, input[63:0] key, output[63:0] cipher_text);
    wire [63:0] ip_out;

    assign ip_out = {
        plain_text[57], plain_text[49], plain_text[41], plain_text[33],
        plain_text[25], plain_text[17], plain_text[9],  plain_text[1],

        plain_text[59], plain_text[51], plain_text[43], plain_text[35],
        plain_text[27], plain_text[19], plain_text[11], plain_text[3],

        plain_text[61], plain_text[53], plain_text[45], plain_text[37],
        plain_text[29], plain_text[21], plain_text[13], plain_text[5],

        plain_text[63], plain_text[55], plain_text[47], plain_text[39],
        plain_text[31], plain_text[23], plain_text[15], plain_text[7],

        plain_text[56], plain_text[48], plain_text[40], plain_text[32],
        plain_text[24], plain_text[16], plain_text[8],  plain_text[0],

        plain_text[58], plain_text[50], plain_text[42], plain_text[34],
        plain_text[26], plain_text[18], plain_text[10], plain_text[2],

        plain_text[60], plain_text[52], plain_text[44], plain_text[36],
        plain_text[28], plain_text[20], plain_text[12], plain_text[4],

        plain_text[62], plain_text[54], plain_text[46], plain_text[38],
        plain_text[30], plain_text[22], plain_text[14], plain_text[6]
    };

    wire[31:0] R0;
    wire[31:0] L0;
    assign R0 = ip_out[31:0];
    assign L0 = ip_out[63:32];

    
    reg[31:0] R1, R2, R3, R4, R5, R6, R7, R8;
    reg[31:0] R9, R10, R11, R12, R13, R14, R15, R16;

    reg[31:0] L1, L2, L3, L4, L5, L6, L7, L8;
    reg[31:0] L9, L10, L11, L12, L13, L14, L15, L16;
    
    wire[47:0] R0_expanded, R1_expanded, R2_expanded, R3_expanded, R4_expanded,
                R5_expanded, R6_expanded, R7_expanded, R8_expanded, R9_expanded,
                R10_expanded, R11_expanded, R12_expanded, R13_expanded,
                R14_expanded, R15_expanded;

    wire[47:0] R0_expanded_xor_key, R1_expanded_xor_key, R2_expanded_xor_key, R3_expanded_xor_key, R4_expanded_xor_key,
                R5_expanded_xor_key, R6_expanded_xor_key, R7_expanded_xor_key, R8_expanded_xor_key, R9_expanded_xor_key,
                R10_expanded_xor_key, R11_expanded_xor_key, R12_expanded_xor_key, R13_expanded_xor_key,
                R14_expanded_xor_key, R15_expanded_xor_key;

    wire[31:0] f_of_R0, f_of_R1, f_of_R2, f_of_R3, f_of_R4,
                f_of_R5, f_of_R6, f_of_R7, f_of_R8, f_of_R9,
                f_of_R10, f_of_R11, f_of_R12, f_of_R13,
                f_of_R14, f_of_R15;

    wire [55:0] key56;

    assign key56 = {
        key[56], key[48], key[40], key[32], key[24], key[16], key[8],
        key[0],  key[57], key[49], key[41], key[33], key[25], key[17],
        key[9],  key[1],  key[58], key[50], key[42], key[34], key[26],
        key[18], key[10], key[2],  key[59], key[51], key[43], key[35],
        key[62], key[54], key[46], key[38], key[30], key[22], key[14],
        key[6],  key[61], key[53], key[45], key[37], key[29], key[21],
        key[13], key[5],  key[60], key[52], key[44], key[36], key[28],
        key[20], key[12], key[4],  key[27], key[19], key[11], key[3]
    };

    wire[27:0] KL0, KL1, KL2, KL3, KL4, KL5, KL6, KL7, KL8, KL9, KL10, KL11, KL12, KL13, KL14, KL15, KL16; 
    wire[27:0] KR0, KR1, KR2, KR3, KR4, KR5, KR6, KR7, KR8, KR9, KR10, KR11, KR12, KR13, KR14, KR15, KR16;
    wire[55:0] CD1, CD2, CD3, CD4, CD5, CD6, CD7, CD8, CD9, CD10, CD11, CD12, CD13, CD14, CD15, CD16;   
    wire[47:0] K1, K2, K3, K4, K5, K6, K7, K8, K9, K10, K11, K12, K13, K14, K15, K16;   
    
    assign KR0 = key56[27:0];
    assign KL0 = key56[55:28];

    assign KR1 = {KR0[26:0], KR0[27]};
    assign KL1 = {KL0[26:0], KL0[27]};
    assign CD1 = {KL1, KR1};
    CDi_to_Ki CDi_to_K1(CD1, K1);

    assign KR2 = {KR1[26:0], KR1[27]};
    assign KL2 = {KL1[26:0], KL1[27]};
    assign CD2 = {KL2, KR2};
    CDi_to_Ki CDi_to_K2(CD2, K2);

    assign KR3 = {KR2[25:0], KR2[27:26]};
    assign KL3 = {KL2[25:0], KL2[27:26]};
    assign CD3 = {KL3, KR3};
    CDi_to_Ki CDi_to_K3(CD3, K3);

    assign KR4 = {KR3[25:0], KR3[27:26]};
    assign KL4 = {KL3[25:0], KL3[27:26]};
    assign CD4 = {KL4, KR4};
    CDi_to_Ki CDi_to_K4(CD4, K4);

    assign KR5 = {KR4[25:0], KR4[27:26]};
    assign KL5 = {KL4[25:0], KL4[27:26]};
    assign CD5 = {KL5, KR5};
    CDi_to_Ki CDi_to_K5(CD5, K5);

    assign KR6 = {KR5[25:0], KR5[27:26]};
    assign KL6 = {KL5[25:0], KL5[27:26]};
    assign CD6 = {KL6, KR6};
    CDi_to_Ki CDi_to_K6(CD6, K6);

    assign KR7 = {KR6[25:0], KR6[27:26]};
    assign KL7 = {KL6[25:0], KL6[27:26]};
    assign CD7 = {KL7, KR7};
    CDi_to_Ki CDi_to_K7(CD7, K7);

    assign KR8 = {KR7[25:0], KR7[27:26]};
    assign KL8 = {KL7[25:0], KL7[27:26]};
    assign CD8 = {KL8, KR8};
    CDi_to_Ki CDi_to_K8(CD8, K8);

    assign KR9 = {KR8[26:0], KR8[27]};
    assign KL9 = {KL8[26:0], KL8[27]};
    assign CD9 = {KL9, KR9};
    CDi_to_Ki CDi_to_K9(CD9, K9);

    assign KR10 = {KR9[25:0], KR9[27:26]};
    assign KL10 = {KL9[25:0], KL9[27:26]};
    assign CD10 = {KL10, KR10};
    CDi_to_Ki CDi_to_K10(CD10, K10);

    assign KR11 = {KR10[25:0], KR10[27:26]};
    assign KL11 = {KL10[25:0], KL10[27:26]};
    assign CD11 = {KL11, KR11};
    CDi_to_Ki CDi_to_K11(CD11, K11);

    assign KR12 = {KR11[25:0], KR11[27:26]};
    assign KL12 = {KL11[25:0], KL11[27:26]};
    assign CD12 = {KL12, KR12};
    CDi_to_Ki CDi_to_K12(CD12, K12);

    assign KR13 = {KR12[25:0], KR12[27:26]};
    assign KL13 = {KL12[25:0], KL12[27:26]};
    assign CD13 = {KL13, KR13};
    CDi_to_Ki CDi_to_K13(CD13, K13);

    assign KR14 = {KR13[25:0], KR13[27:26]};
    assign KL14 = {KL13[25:0], KL13[27:26]};
    assign CD14 = {KL14, KR14};
    CDi_to_Ki CDi_to_K14(CD14, K14);

    assign KR15 = {KR14[25:0], KR14[27:26]};
    assign KL15 = {KL14[25:0], KL14[27:26]};
    assign CD15 = {KL15, KR15};
    CDi_to_Ki CDi_to_K15(CD15, K15);

    assign KR16 = {KR15[26:0], KR15[27]};
    assign KL16 = {KL15[26:0], KL15[27]};
    assign CD16 = {KL16, KR16};
    CDi_to_Ki CDi_to_K16(CD16, K16);
 
    R_Expanded_xor_Key R_Expanded_xor_Key0(R0, K16, R0_expanded_xor_key);
    S_box s_box1(R0_expanded_xor_key, f_of_R0);

    R_Expanded_xor_Key R_Expanded_xor_Key1(R1, K15, R1_expanded_xor_key);
    S_box s_box2(R1_expanded_xor_key, f_of_R1);

    R_Expanded_xor_Key R_Expanded_xor_Key2(R2, K14, R2_expanded_xor_key);
    S_box s_box3(R2_expanded_xor_key, f_of_R2);

    R_Expanded_xor_Key R_Expanded_xor_Key3(R3, K13, R3_expanded_xor_key);
    S_box s_box4(R3_expanded_xor_key, f_of_R3);

    R_Expanded_xor_Key R_Expanded_xor_Key4(R4, K12, R4_expanded_xor_key);
    S_box s_box5(R4_expanded_xor_key, f_of_R4);

    R_Expanded_xor_Key R_Expanded_xor_Key5(R5, K11, R5_expanded_xor_key);
    S_box s_box6(R5_expanded_xor_key, f_of_R5);

    R_Expanded_xor_Key R_Expanded_xor_Key6(R6, K10, R6_expanded_xor_key);
    S_box s_box7(R6_expanded_xor_key, f_of_R6);

    R_Expanded_xor_Key R_Expanded_xor_Key7(R7, K9, R7_expanded_xor_key);
    S_box s_box8(R7_expanded_xor_key, f_of_R7);

    R_Expanded_xor_Key R_Expanded_xor_Key8(R8, K8, R8_expanded_xor_key);
    S_box s_box9(R8_expanded_xor_key, f_of_R8);

    R_Expanded_xor_Key R_Expanded_xor_Key9(R9, K7, R9_expanded_xor_key);
    S_box s_box10(R9_expanded_xor_key, f_of_R9);

    R_Expanded_xor_Key R_Expanded_xor_Key10(R10, K6, R10_expanded_xor_key);
    S_box s_box11(R10_expanded_xor_key, f_of_R10);

    R_Expanded_xor_Key R_Expanded_xor_Key11(R11, K5, R11_expanded_xor_key);
    S_box s_box12(R11_expanded_xor_key, f_of_R11);

    R_Expanded_xor_Key R_Expanded_xor_Key12(R12, K4, R12_expanded_xor_key);
    S_box s_box13(R12_expanded_xor_key, f_of_R12);

    R_Expanded_xor_Key R_Expanded_xor_Key13(R13, K3, R13_expanded_xor_key);
    S_box s_box14(R13_expanded_xor_key, f_of_R13);

    R_Expanded_xor_Key R_Expanded_xor_Key14(R14, K2, R14_expanded_xor_key);
    S_box s_box15(R14_expanded_xor_key, f_of_R14);

    R_Expanded_xor_Key R_Expanded_xor_Key15(R15, K1, R15_expanded_xor_key);
    S_box s_box16(R15_expanded_xor_key, f_of_R15);
    
    always @(posedge Reset, posedge clk) begin
        if(Reset) begin
            L1 <= 0;
            R1 <= 0;
        end else begin    
            L1 <= R0;
            R1 <= L0 ^ f_of_R0;   
        end
    end
    
    always @(posedge Reset, posedge clk) begin
        if(Reset) begin
            L2 <= 0;
            R2 <= 0;
        end else begin    
            L2 <= R1;
            R2 <= L1 ^ f_of_R1;   
        end
    end

    always @(posedge Reset, posedge clk) begin
        if(Reset) begin
            L3 <= 0;
            R3 <= 0;
        end else begin    
            L3 <= R2;
            R3 <= L2 ^ f_of_R2;   
        end
    end

    always @(posedge Reset, posedge clk) begin
        if(Reset) begin
            L4 <= 0;
            R4 <= 0;
        end else begin    
            L4 <= R3;
            R4 <= L3 ^ f_of_R3;   
        end
    end

    always @(posedge Reset, posedge clk) begin
        if(Reset) begin
            L5 <= 0;
            R5 <= 0;
        end else begin    
            L5 <= R4;
            R5 <= L4 ^ f_of_R4;   
        end
    end

    always @(posedge Reset, posedge clk) begin
        if(Reset) begin
            L6 <= 0;
            R6 <= 0;
        end else begin    
            L6 <= R5;
            R6 <= L5 ^ f_of_R5;   
        end
    end

    always @(posedge Reset, posedge clk) begin
        if(Reset) begin
            L7 <= 0;
            R7 <= 0;
        end else begin    
            L7 <= R6;
            R7 <= L6 ^ f_of_R6;   
        end
    end

    always @(posedge Reset, posedge clk) begin
        if(Reset) begin
            L8 <= 0;
            R8 <= 0;
        end else begin    
            L8 <= R7;
            R8 <= L7 ^ f_of_R7;   
        end
    end

    always @(posedge Reset, posedge clk) begin
        if(Reset) begin
            L9 <= 0;
            R9 <= 0;
        end else begin    
            L9 <= R8;
            R9 <= L8 ^ f_of_R8;   
        end
    end

    always @(posedge Reset, posedge clk) begin
        if(Reset) begin
            L10 <= 0;
            R10 <= 0;
        end else begin    
            L10 <= R9;
            R10 <= L9 ^ f_of_R9;   
        end
    end

    always @(posedge Reset, posedge clk) begin
        if(Reset) begin
            L11 <= 0;
            R11 <= 0;
        end else begin    
            L11 <= R10;
            R11 <= L10 ^ f_of_R10;   
        end
    end

    always @(posedge Reset, posedge clk) begin
        if(Reset) begin
            L12 <= 0;
            R12 <= 0;
        end else begin    
            L12 <= R11;
            R12 <= L11 ^ f_of_R11;   
        end
    end

    always @(posedge Reset, posedge clk) begin
        if(Reset) begin
            L13 <= 0;
            R13 <= 0;
        end else begin    
            L13 <= R12;
            R13 <= L12 ^ f_of_R12;   
        end
    end

    always @(posedge Reset, posedge clk) begin
        if(Reset) begin
            L14 <= 0;
            R14 <= 0;
        end else begin    
            L14 <= R13;
            R14 <= L13 ^ f_of_R13;   
        end
    end

    always @(posedge Reset, posedge clk) begin
        if(Reset) begin
            L15 <= 0;
            R15 <= 0;
        end else begin    
            L15 <= R14;
            R15 <= L14 ^ f_of_R14;   
        end
    end

    always @(posedge Reset, posedge clk) begin
        if(Reset) begin
            L16 <= 0;
            R16 <= 0;
        end else begin    
            L16 <= R15;
            R16 <= L15 ^ f_of_R15;   
        end
    end

    Final_Perm fp({R16, L16}, cipher_text);
endmodule