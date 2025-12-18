`timescale 1s/1ns

module toptb;


reg clk,clr,mwr,s;
reg[3:0] maddr;
reg[7:0] mdi;
wire [7:0]op;

top dut(.clk(clk),.clr(clr),.mwr(mwr),.s(s),.maddr(maddr),.mdi(mdi),.op(op));

always #1 clk=~clk;
initial begin
	$dumpfile("topt.vcd");
	$dumpvars(0,toptb);
	clk=0;
	clr=1;
	s=1;
	#10;
	clr=0;
	clk=0;
	clr=1;
	s=1;
	#10;
	clr=0;

    // 1. Program Address 0: LDA 9
    maddr = 4'b0000;
    mdi = 8'b00011001; 
    #10;               // Offset from clock edge
    mwr = 1;          // Press
    #20;              // Hold for 2+ cycles
    mwr = 0;          // Release
    #10;

    maddr = 4'b0001;
    mdi = 8'b00101010; 
    #10;               // Offset from clock edge
    mwr = 1;          // Press
    #20;              // Hold for 2+ cycles
    mwr = 0;          // Release
    #10;

    maddr = 4'b0010;
    mdi = 8'b01001011; 
    #10;               // Offset from clock edge
    mwr = 1;          // Press
    #20;              // Hold for 2+ cycles
    mwr = 0;          // Release
    #10;

    // 2. Program Address 1: OUT (E0)
    maddr = 4'b0011;
    mdi = 8'b11100000; 
    #10;
    mwr = 1;
    #20;
    mwr = 0;
    #10;

    // 3. Program Address 2: HLT (F0)
    maddr = 4'b0100;
    mdi = 8'b11000000; 
    #10;
    mwr = 1;
    #20;
    mwr = 0;
    #10;

    // 4. Program Address 9: Data 99
    maddr = 4'b1001;
    mdi = 8'b00001010;     
    #10;
    mwr = 1;
    #20;
    mwr = 0;
    #10;

    maddr = 4'b1010;
    mdi = 8'b00001010;       
    #10;
    mwr = 1;
    #20;
    mwr = 0;



    // Run Mode
    s = 0;
    #500;
    $finish;

end 
endmodule
