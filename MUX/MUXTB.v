module muxtb;
reg [7:0] a,b;
reg s;
wire [7:0] o;
MUX dut (
        .a(a), 
        .b(b), 
        .s(s), 
        .o(o)
    );
initial begin 
	$dumpfile("muxg.vcd");
	$dumpvars(0,muxtb);
	$monitor("Time:%0t | A:%d  B:%d  Sel:%b | Output:%d", $time, a, b, s, o);
	a = 0; b = 0; s = 0;
        #10;
	a = 10; 
        b = 20;
        s = 0;
        #10;
	if (o == 10) $display("PASS: Selected A (10)");
        else $display("FAIL: Expected 10, got %d", o);
	s = 1; 
        #10;

        if (o == 20) $display("PASS: Selected B (20)");
        else $display("FAIL: Expected 20, got %d", o);
	b = 99; 
        #10;

        if (o == 99) $display("PASS: Output updated to new B (99)");

        $finish;
    end
endmodule