// File: pctb.v
`timescale 1ns/1ns

module pctb;
    reg clk, clr, en;
    reg [1:0] cl;      // Control Lines
    reg [3:0] din;
    wire [3:0] o;

    // Instantiate your PC
    pc dut (
        .clk(clk), 
        .clr(clr), 
        .en(en), 
        .cl(cl), 
        .din(din), 
        .o(o)
    );

    // Clock Setup
    always #5 clk = ~clk;

    initial begin
        $dumpfile("pcg.vcd");
        $dumpvars(0, pctb);
        
        // Monitor prints the status
        $monitor("Time:%0t | Mode:%b | In:%d | Count:%d | Out:%h", 
                 $time, cl, din, dut.cn, o);

        // 1. Initialize
        clk=0; clr=1; cl=2'b00; en=0; din=0;
        #10;
        
        // Release Reset
        clr=0;

        // 2. Test UP (Mode 01)
        cl = 2'b01; 
        #10; // Count 1
        #10; // Count 2
        #10; // Count 3
        if (dut.cn == 3) $display("PASS: Counted UP to 3");

        // 3. Test DOWN (Mode 10)
        cl = 2'b10;
        #10; // Back to 2
        if (dut.cn == 2) $display("PASS: Counted DOWN to 2");

        // 4. Test JUMP/LOAD (Mode 11)
        cl = 2'b11;
        din = 12;
        #10;
        if (dut.cn == 12) $display("PASS: JUMPED to 12");

        // 5. Test HOLD (Mode 00)
        cl = 2'b00;
        #10;
        if (dut.cn == 12) $display("PASS: HELD value at 12");

        // 6. Test Output Enable
        en = 1;
        #10;
        if (o == 12) $display("PASS: Output Enabled (12)");

        $finish;
    end
endmodule