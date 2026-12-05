module HA(input a,b, output sum,carry);
assign sum = a ^ b;
assign carry = a & b;
endmodule

module FA(input a,b,cin, output sum,carry);
assign sum = a ^ b ^ cin;
assign carry = (a&b) | (b&cin) | (a&cin);
endmodule


module vedic2(input [3:0] A,B, output [7:0] P);

wire [15:0] pp;
wire c1,c2a,c2b,c3a,c3b,c3c;
wire c4a,c4b,c4c,c5a,c5b;
wire s2,s3a,s3b,s4a,s4b,s5a;

assign pp[0] = A[0]&B[0];
assign pp[1] = A[0]&B[1];
assign pp[2] = A[0]&B[2];
assign pp[3] = A[0]&B[3];

assign pp[4] = A[1]&B[0];
assign pp[5] = A[1]&B[1];
assign pp[6] = A[1]&B[2];
assign pp[7] = A[1]&B[3];

assign pp[8] = A[2]&B[0];
assign pp[9] = A[2]&B[1];
assign pp[10] = A[2]&B[2];
assign pp[11] = A[2]&B[3];

assign pp[12] = A[3]&B[0];
assign pp[13] = A[3]&B[1];
assign pp[14] = A[3]&B[2];
assign pp[15] = A[3]&B[3];

assign P[0] = pp[0];

HA h1(pp[1],pp[4],P[1],c1);

FA f1(pp[2],pp[5],pp[8],s2,c2a);
HA h2(s2,c1,P[2],c2b);

FA f2(pp[3],pp[6],pp[9],s3a,c3a);
FA f3(pp[12],c2a,c2b,s3b,c3b);
HA h3(s3a,s3b,P[3],c3c);

FA f4(pp[7],pp[10],pp[13],s4a,c4a);
FA f5(c3a,c3b,c3c,s4b,c4b);
HA h4(s4a,s4b,P[4],c4c);

FA f6(pp[11],pp[14],c4a,s5a,c5a);
FA f7(s5a,c4b,c4c,P[5],c5b);

FA f8(pp[15],c5a,c5b,P[6],P[7]);

endmodule


module RCA2(input [1:0] a,b, input cin,
output [1:0] sum, output carry);

wire c1;

FA f0(a[0],b[0],cin,sum[0],c1);
FA f1(a[1],b[1],c1,sum[1],carry);

endmodule


module RCA4(input [3:0] a,b, input cin,
output [3:0] sum, output carry);

wire c1,c2,c3;

FA f0(a[0],b[0],cin,sum[0],c1);
FA f1(a[1],b[1],c1,sum[1],c2);
FA f2(a[2],b[2],c2,sum[2],c3);
FA f3(a[3],b[3],c3,sum[3],carry);

endmodule


module BEC3(input [2:0] in, output [2:0] out);

assign out[0] = ~in[0];
assign out[1] = in[1]^in[0];
assign out[2] = in[2]^(in[1]&in[0]);

endmodule


module BEC5(input [4:0] in, output [4:0] out);

assign out[0] = ~in[0];
assign out[1] = in[1]^in[0];
assign out[2] = in[2]^(in[1]&in[0]);
assign out[3] = in[3]^(in[2]&in[1]&in[0]);
assign out[4] = in[4]^(in[3]&in[2]&in[1]&in[0]);

endmodule


module clsa2(input [7:0] A,B, input Cin,
output [7:0] Sum, output Cout);

wire c1,c2;
wire [1:0] sum2;
wire c2_rca;
wire [2:0] temp2,bec2;

wire [3:0] sum4;
wire c4_rca;
wire [4:0] temp4,bec4;

// Group 1

RCA2 r1(A[1:0],B[1:0],Cin,Sum[1:0],c1);

// Group 2

RCA2 r2(A[3:2],B[3:2],1'b0,sum2,c2_rca);

assign temp2[0] = sum2[0];
assign temp2[1] = sum2[1];
assign temp2[2] = c2_rca;

BEC3 b1(temp2,bec2);

assign Sum[2] = c1 ? bec2[0] : sum2[0];
assign Sum[3] = c1 ? bec2[1] : sum2[1];
assign c2 = c1 ? bec2[2] : c2_rca;

// Group 3

RCA4 r3(A[7:4],B[7:4],1'b0,sum4,c4_rca);

assign temp4[0] = sum4[0];
assign temp4[1] = sum4[1];
assign temp4[2] = sum4[2];
assign temp4[3] = sum4[3];
assign temp4[4] = c4_rca;

BEC5 b2(temp4,bec4);

assign Sum[4] = c2 ? bec4[0] : sum4[0];
assign Sum[5] = c2 ? bec4[1] : sum4[1];
assign Sum[6] = c2 ? bec4[2] : sum4[2];
assign Sum[7] = c2 ? bec4[3] : sum4[3];
assign Cout = c2 ? bec4[4] : c4_rca;

endmodule


module vedic8(input [7:0] A,B, output [15:0] P);

wire [7:0] m0,m1,m2,m3;
wire [7:0] sum1,sum2,sum3;
wire ca1,ca2,ca3;

// 4x4 Vedic multipliers

vedic2 mult0(A[3:0],B[3:0],m0);
vedic2 mult1(A[3:0],B[7:4],m1);
vedic2 mult2(A[7:4],B[3:0],m2);
vedic2 mult3(A[7:4],B[7:4],m3);

// First addition

clsa2 adder1(m2,m1,1'b0,sum1,ca1);

// Second addition

clsa2 adder2(sum1,{4'b0000,m0[7:4]},1'b0,sum2,ca2);

// Third addition

clsa2 adder3(m3,{3'b000,ca1,sum2[7:4]},ca2,sum3,ca3);

// Final product

assign P[0] = m0[0];
assign P[1] = m0[1];
assign P[2] = m0[2];
assign P[3] = m0[3];

assign P[4] = sum2[0];
assign P[5] = sum2[1];
assign P[6] = sum2[2];
assign P[7] = sum2[3];

assign P[8] = sum3[0];
assign P[9] = sum3[1];
assign P[10] = sum3[2];
assign P[11] = sum3[3];
assign P[12] = sum3[4];
assign P[13] = sum3[5];
assign P[14] = sum3[6];
assign P[15] = sum3[7];

endmodule
module mac_acc(
    input clk,
    input reset,
    input en,
    input [15:0] product,
    output reg [15:0] acc
);

always @(posedge clk) begin
    if (reset)
        acc <= 16'b0;
    else if (en)
        acc <= acc + product;
end

endmodule


 
module sigmoid(
    input signed [15:0] x,
    output reg [7:0] y
);

always @(*) begin
    if (x <= -16'sd512)
        y = 8'd30;
    else if (x <= -16'sd256)
        y = 8'd69;
    else if (x <= -16'sd128)
        y = 8'd96;
    else if (x < 0)
        y = 8'd112;
    else if (x == 0)
        y = 8'd128;
    else if (x < 16'sd128)
        y = 8'd144;
    else if (x < 16'sd256)
        y = 8'd159;
    else if (x < 16'sd512)
        y = 8'd186;
    else
        y = 8'd225;
end

endmodule

 
module ann_mac(
    input clk,
    input reset,
    input en,
    input [7:0] A,B,
    output [15:0] acc,
    output [7:0] y
);

wire [15:0] product;
wire [15:0] acc_internal;
 
vedic8 mult(
    .A(A),
    .B(B),
    .P(product)
);

 
mac_acc mac(
    .clk(clk),
    .reset(reset),
    .en(en),
    .product(product),
    .acc(acc_internal)
);
 
sigmoid act(
    .x($signed(acc_internal)),
    .y(y)
);

assign acc = acc_internal;

endmodule