// ---------------------------------------------
// FILE: vedic_16x16.v
// ---------------------------------------------

module vedic_16x16 (
    input [15:0] a, b,
    output [31:0] p
);
    wire [15:0] p0, p1, p2, p3;
    
    vedic_8x8 v0(.a(a[7:0]),  .b(b[7:0]),  .p(p0));
    vedic_8x8 v1(.a(a[15:8]), .b(b[7:0]),  .p(p1));
    vedic_8x8 v2(.a(a[7:0]),  .b(b[15:8]), .p(p2));
    vedic_8x8 v3(.a(a[15:8]), .b(b[15:8]), .p(p3));
    
    wire [31:0] term1 = {16'h0000, p0};
    wire [31:0] term2 = {8'h00, p1, 8'h00};
    wire [31:0] term3 = {8'h00, p2, 8'h00};
    wire [31:0] term4 = {p3, 16'h0000};
    
    wire [31:0] sum1, sum2;
    ksa_32 add1(.A(term1), .B(term2), .Cin(1'b0), .Sum(sum1), .Cout());
    ksa_32 add2(.A(term3), .B(term4), .Cin(1'b0), .Sum(sum2), .Cout());
    ksa_32 add3(.A(sum1), .B(sum2), .Cin(1'b0), .Sum(p), .Cout());
endmodule