module alutb;
reg [7:0] a,b;
reg sub,en;
wire [7:0] bus;

alu dut (.a(a),.b(b),.bus(bus),.sub(sub),.en(en));

initial begin 

	$dumpfile("alu_test.vcd");
        $dumpvars(0, alutb);
	$display("Time\t A\t B\t Sub\t En\t Bus Output");
        $display("----------------------------------------------------");
        $monitor("%0dns\t %d\t %d\t %b\t %b\t %h", $time, a, b, sub, en, bus);
	a = 10; b = 5; sub = 0; en = 1;
	 #10;
	if (dut.result==15)
		$display("pass");
       
	a = 5; b = 50; sub = 1; en = 1;
	 #10;
	if (dut.result==-45)
		$display("pass");
        
	a = 50; b = 50; sub = 0; en = 0;
	 #10;
	if (dut.result==100)
		$display("pass");
        
	en=1;
	 #10;
	if (bus==dut.result)
		$display("pass");
	#10;
	$finish;
end
endmodule