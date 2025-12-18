module ram(input clk,ce,wr,input[3:0]adr,input[7:0]di,output[7:0]do);

reg [7:0] mem [15:0];


always @(posedge clk) begin
	if(ce&&wr) begin
		mem[adr]<=di;
	end
end
assign do=(ce && !wr)? mem[adr]:8'bz;
endmodule