module idtb;
reg [3:0] oc;
reg [6:1] t;

wire [1:0] pm;
wire po, ro, ri, mi, ai, ao, bi, ii, io, sr, oi, su, ado;

id uut (
        .oc(oc), 
        .t(t), 
        .pm(pm), 
        .po(po), .ro(ro), .ri(ri), .mi(mi), 
        .ai(ai), .ao(ao), .bi(bi), 
        .ii(ii), .io(io), .sr(sr), .oi(oi), 
        .su(su), .ado(ado)
    );
task rc;
	input[3:0] oct;
	integer i;
	begin
		oc=oct;
		$display("\n--- Testing Opcode: %b ---", oc);
		for (i = 1; i <= 6; i = i + 1) begin
                t = 0;
                t[i] = 1; // Activate only one T bit at a time
                #10;	
		$write("T%0d: ", i);
                if (po) $write("po "); if (mi) $write("mi ");
                if (ro) $write("ro "); if (ri) $write("ri ");
                if (ii) $write("ii "); if (io) $write("io ");
                if (ai) $write("ai "); if (ao) $write("ao ");
                if (bi) $write("bi "); if (oi) $write("oi ");
                if (su) $write("su "); if (ado) $write("ado ");
                if (sr) $write("SR-RESET ");
                if (pm == 2'b01) $write("PC++ ");
                if (pm == 2'b11) $write("JUMP ");
                
                $display("");
		if (sr) begin
                    $display("    (Reset Triggered at T%0d)", i);
                    i = 7;
                end
            end
        end
    endtask

    initial begin	
	$dumpfile("idg");
        $dumpvars(0, idtb);	
		oc=0;
		t=0;
		$display("=== STARTING ID MODULE SIMULATION ===");
		rc(4'b0001);		
		rc(4'b0010);
		rc(4'b0100);
		rc(4'b1110);
		rc(4'b1111);
		rc(4'b1100);		

		$display("\n=== SIMULATION COMPLETE ===");
        $finish;
    end
      
endmodule
		











	