module ramtb;
    reg clk, ro, ri;
    reg [3:0] addr;
    reg [7:0] di;
    wire [7:0] bus;

    // Instantiate your RAM module
    ram dut (
        .clk(clk), 
        .ro(ro), 
        .ri(ri), 
        .addr(addr), 
        .do(di), 
        .bus(bus)
    );

    // Clock Generation
    always #5 clk = ~clk;

    initial begin
        $dumpfile("ramg.vcd");
        $dumpvars(0, ramtb);
        $monitor("Time:%0t | Addr:%d | WR:%b En:%b | In:%d Out:%h", 
                 $time, addr, ri, ro, di, bus);

        // 1. Initialize
        clk=0;
 ri=0; 
ro=0;
 addr=0;
di=0;
        #10;

        // 2. WRITE Operation (Save '42' into Slot 5)
        addr = 5;
        di = 42;
        ri = 1; // Write Mode
        #10;
        
        // Stop Writing
        ri = 0; 
        #10;

        // 3. READ Operation (Read from Slot 5)
        addr = 5;
        ro = 1;
        
        #10;

        if (bus == 42) $display("PASS: RAM remembered 42 at Address 5");
        else $display("FAIL: Expected 42, got %d", bus);

        // 4. CHECK EMPTY SLOT (Slot 8 should be 0)
        addr = 8;
        #10;
        if (bus == 0) $display("PASS: Address 8 is empty (0)");

        $finish;
    end
endmodule