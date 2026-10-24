module ripple_carry_adder (
    input [3:0] a, b,
    input cin, 
    output [3:0] sum,
    output c_out 
);
wire [2:0] c; 
full_adder FA0 (a[0], b[0], cin, sum[0], c[0]); 
full_adder FA1 (a[1], b[1], c[0], sum[1], c[1]);
full_adder FA2 (a[2], b[2], c[1], sum[2], c[2]);
full_adder FA3 (a[3], b[3], c[2], sum[3], c_out);
endmodule
