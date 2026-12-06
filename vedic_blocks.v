// ---------------------------------------------
// FILE: vedic_blocks.v
// ---------------------------------------------

module vedic_2x2 (
    input [1:0] a, b,
    output [3:0] p
);
    wire [3:0] w;
    wire w_c;
    
    assign w[0] = a[0] & b[0];
    assign w[1] = a[1] & b[0];
    assign w[2] = a[0] & b[1];
    assign w[3] = a[1] & b[1];
    
    assign p[0] = w[0];
    half_adder ha1(.a(w[1]), .b(w[2]), .sum(p[1]), .carry(w_c));
    half_adder ha2(.a(w_c), .b(w[3]), .sum(p[2]), .carry(p[3]));
endmodule

module vedic_4x4 (
    input [3:0] a, b,
    output [7:0] p
);
    wire [3:0] p0, p1, p2, p3;
    
    vedic_2x2 v0(.a(a[1:0]), .b(b[1:0]), .p(p0));
    vedic_2x2 v1(.a(a[3:2]), .b(b[1:0]), .p(p1));
    vedic_2x2 v2(.a(a[1:0]), .b(b[3:2]), .p(p2));
    vedic_2x2 v3(.a(a[3:2]), .b(b[3:2]), .p(p3));
    
    wire [7:0] term1 = {4'b0000, p0};
    wire [7:0] term2 = {2'b00, p1, 2'b00};
    wire [7:0] term3 = {2'b00, p2, 2'b00};
    wire [7:0] term4 = {p3, 4'b0000};
    
    wire [7:0] sum1, sum2;
    ksa_8 add1(.A(term1), .B(term2), .Cin(1'b0), .Sum(sum1), .Cout());
    ksa_8 add2(.A(term3), .B(term4), .Cin(1'b0), .Sum(sum2), .Cout());
    ksa_8 add3(.A(sum1), .B(sum2), .Cin(1'b0), .Sum(p), .Cout());
endmodule

module vedic_8x8 (
    input [7:0] a, b,
    output [15:0] p
);
    wire [7:0] p0, p1, p2, p3;
    
    vedic_4x4 v0(.a(a[3:0]), .b(b[3:0]), .p(p0));
    vedic_4x4 v1(.a(a[7:4]), .b(b[3:0]), .p(p1));
    vedic_4x4 v2(.a(a[3:0]), .b(b[7:4]), .p(p2));
    vedic_4x4 v3(.a(a[7:4]), .b(b[7:4]), .p(p3));
    
    wire [15:0] term1 = {8'h00, p0};
    wire [15:0] term2 = {4'h0, p1, 4'h0};
    wire [15:0] term3 = {4'h0, p2, 4'h0};
    wire [15:0] term4 = {p3, 8'h00};
    
    wire [15:0] sum1, sum2;
    ksa_16 add1(.A(term1), .B(term2), .Cin(1'b0), .Sum(sum1), .Cout());
    ksa_16 add2(.A(term3), .B(term4), .Cin(1'b0), .Sum(sum2), .Cout());
    ksa_16 add3(.A(sum1), .B(sum2), .Cin(1'b0), .Sum(p), .Cout());
endmodule