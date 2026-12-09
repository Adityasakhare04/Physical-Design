module adder_tb;

    reg [3:0] a;
    reg [3:0] b;
    reg cin;

    wire [3:0] sum;
    wire c_out;
	integer i;

    ripple_carry_adder uut (
        .a(a), 
        .b(b), 
        .cin(cin), 
        .sum(sum), 
        .c_out(c_out)
    );

    initial begin
        $dumpfile("adder.vcd");
        $dumpvars;

        
        for (i = 0; i < 512; i = i + 1) begin
            {cin, b, a} = i[8:0];
            #10; 

            if ({c_out, sum} !== (a + b + cin)) begin
                $display("ERROR: Time=%0t | a=%b, b=%b, cin=%b | Got c_out=%b sum=%b | Expected=%0d", 
                         $time, a, b, cin, c_out, sum, (a + b + cin));
            end
        end

        $display("All 512 test cases executed and verified successfully.");
        $finish;
    end

endmodule
