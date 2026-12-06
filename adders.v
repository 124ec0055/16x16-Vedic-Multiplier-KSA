// ---------------------------------------------
// FILE: adders.v
// ---------------------------------------------

module half_adder(input a, b, output sum, carry);
    assign sum = a ^ b;
    assign carry = a & b;
endmodule

// 8-bit Kogge-Stone Adder
module ksa_8 (
    input [7:0] A, B, 
    input Cin, 
    output [7:0] Sum, 
    output Cout
);
    wire [7:0] P0 = A ^ B;
    wire [7:0] G0 = A & B;
    wire [7:0] G0_c = {G0[7:1], G0[0] | (P0[0] & Cin)};
    wire [7:0] P0_c = P0;
    
    wire [7:0] P1 = P0_c & {P0_c[6:0], 1'b1};
    wire [7:0] G1 = G0_c | (P0_c & {G0_c[6:0], 1'b0});
    
    wire [7:0] P2 = P1 & {P1[5:0], 2'b11};
    wire [7:0] G2 = G1 | (P1 & {G1[5:0], 2'b00});
    
    wire [7:0] P3 = P2 & {P2[3:0], 4'hF};
    wire [7:0] G3 = G2 | (P2 & {G2[3:0], 4'h0});
    
    assign Sum = P0 ^ {G3[6:0], Cin};
    assign Cout = G3[7];
endmodule

// 16-bit Kogge-Stone Adder
module ksa_16 (
    input [15:0] A, B, 
    input Cin, 
    output [15:0] Sum, 
    output Cout
);
    wire [15:0] P0 = A ^ B;
    wire [15:0] G0 = A & B;
    wire [15:0] G0_c = {G0[15:1], G0[0] | (P0[0] & Cin)};
    wire [15:0] P0_c = P0;
    
    wire [15:0] P1 = P0_c & {P0_c[14:0], 1'b1};
    wire [15:0] G1 = G0_c | (P0_c & {G0_c[14:0], 1'b0});
    
    wire [15:0] P2 = P1 & {P1[13:0], 2'b11};
    wire [15:0] G2 = G1 | (P1 & {G1[13:0], 2'b00});
    
    wire [15:0] P3 = P2 & {P2[11:0], 4'hF};
    wire [15:0] G3 = G2 | (P2 & {G2[11:0], 4'h0});
    
    wire [15:0] P4 = P3 & {P3[7:0], 8'hFF};
    wire [15:0] G4 = G3 | (P3 & {G3[7:0], 8'h00});
    
    assign Sum = P0 ^ {G4[14:0], Cin};
    assign Cout = G4[15];
endmodule

// 32-bit Kogge-Stone Adder
module ksa_32 (
    input [31:0] A, B, 
    input Cin, 
    output [31:0] Sum, 
    output Cout
);
    wire [31:0] P0 = A ^ B;
    wire [31:0] G0 = A & B;
    wire [31:0] G0_c = {G0[31:1], G0[0] | (P0[0] & Cin)};
    wire [31:0] P0_c = P0;
    
    wire [31:0] P1 = P0_c & {P0_c[30:0], 1'b1};
    wire [31:0] G1 = G0_c | (P0_c & {G0_c[30:0], 1'b0});
    
    wire [31:0] P2 = P1 & {P1[29:0], 2'b11};
    wire [31:0] G2 = G1 | (P1 & {G1[29:0], 2'b00});
    
    wire [31:0] P3 = P2 & {P2[27:0], 4'hF};
    wire [31:0] G3 = G2 | (P2 & {G2[27:0], 4'h0});
    
    wire [31:0] P4 = P3 & {P3[23:0], 8'hFF};
    wire [31:0] G4 = G3 | (P3 & {G3[23:0], 8'h00});
    
    wire [31:0] P5 = P4 & {P4[15:0], 16'hFFFF};
    wire [31:0] G5 = G4 | (P4 & {G4[15:0], 16'h0000});
    
    assign Sum = P0 ^ {G5[30:0], Cin};
    assign Cout = G5[31];
endmodule