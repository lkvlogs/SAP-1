module seqtb;

  reg clk, clr;
    wire [6:1] t;

 seq dut (.clk(clk),.clr(clr), .t(t));

  always #5 clk = ~clk;

 initial begin
        $dumpfile("sequencer_test.vcd");
        $dumpvars(0, seqtb);
        $monitor("Time:%0t | Reset:%b | T-States: %b", $time, clr, t);

	clk=0; clr=1;
        #10;

	clr=0;
    

        if (t == 6'b000001) $display("PASS: Step T1 Active");
	else
	 $display("fail");
	 

	#10; 
        #10; 
        #10; 
        #10; 
        #10;

	if (t == 6'b100000) $display("PASS: Step T6 Active");
	else
	 $display("fail");

	#10; 
        if (t == 6'b000001) $display("PASS: Successfully looped back to T1");
	else
	 $display("fail");

	
        $finish;
    end
endmodule