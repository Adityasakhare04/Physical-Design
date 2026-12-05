module ripple_carry_adder (
    input clk,rst,
    input [3:0] a, b,
    input cin, 
    output [3:0] sum_q,
    output cout_q 
);
wire [2:0] c; 
reg c_q;
reg [3:0] a_q,b_q;

always@(posedge clk or negedge rst)begin
if(!rst)begin	
a_q <=0;
b_q <=0;
c_q <= 0;
end else begin
a_q <=a;
b_q <=b;
c_q <= cin;
end

reg cout_q,c_out;
reg [3:0] sum_q,sum;
always@(posedge clk or negedge rst)begin
if(!rst)begin	
sum_q <=0;
cout_q<=0;
end else begin
sum_q <=sum;
cout_q<=c_out;
end

full_adder FA0 (a_q[0], b_q[0], c_q, sum[0], c[0]); 
full_adder FA1 (a_q[1], b_q[1], c[0], sum[1], c[1]);
full_adder FA2 (a_q[2], b_q[2], c[1], sum[2], c[2]);
full_adder FA3 (a_q[3], b_q[3], c[2], sum[3], c_out);
endmodule
