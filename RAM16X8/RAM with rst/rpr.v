module ram(input clk,rst,ce,wr,input[3:0]adr,input[7:0]di,output[7:0]do);

reg [7:0] mem [15:0];
integer i;


always @(posedge clk or posedge rst) begin
	if (rst)  
	begin
 		mem[0]<=8'b00010100;// LDA 4
		mem[1]<=8'b00100101;// ADD 5
		mem[2]<=8'b01110000;// OUT
		mem[3]<=8'b11110000;// sta
		mem[4]<=8'b10000111;// HLT
		mem[5]<=8'b00000010;// Value: 2
		mem[6]<=8'b00000011;// Value: 3
		
		for (i=7;i<16;i=i+1) 
			mem[i]=8'b00000000;
	end
	
	else
	begin
		if(ce&&wr) 
		begin
			mem[adr]<=di;
		end
	end
end
assign do=(ce && !wr)? mem[adr]:8'bz;
endmodule