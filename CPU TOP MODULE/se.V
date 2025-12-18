module seq (input clk,s,clr,sr,output reg [6:1] t);

always @(posedge clk or posedge clr)
	begin
		if(clr||sr) begin
			t<=6'b000001;
		end
		else if (!s) begin
			t <= {t[5:1], t[6]}; 
        end
    end

endmodule