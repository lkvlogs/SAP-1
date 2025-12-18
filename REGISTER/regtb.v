module reg_tb;
reg clk,rst,ld,en;
reg [7:0] din;
wire [7:0] ao,bus;

regs dut(.clk(clk),.ld(ld),.rst(rst),.en(en),.din(din),.bus(bus),.ao(ao));

always #5 clk=~clk;
initial begin
        $dumpfile("register_test.vcd");
        $dumpvars(0, reg_tb);
	$monitor("Time:%0t | ld:%b En:%b din:%d | Stored:%d Bus:%h",$time, ld, en, din, dut.sv, bus);
	clk=0; rst=1; ld=0; en=0; din=0;
        #10;
        rst=0;
	din = 55;
        ld = 1;
        #10;
        ld = 0;
	din = 99;
        #10;
	if (dut.sv ==55)
	$display("pass");
	else
	$display("fail");
	en = 1;
        #10;

        if (bus == 55)
		$display("PASS");
	else
		$display("fail");
	en = 0;
        #10;
        if (bus === 8'bz)
            $display("PASS");
	else
		$display("fail");
	
        $finish;
end
endmodule