module ram(input clk,clr,ri,ro,input[3:0]addr,input[7:0]dm,output[7:0]bus);

reg [7:0] mem [15:0];

integer i;

always @(posedge clk or posedge clr) begin
	if (clr)  
	begin
 		for (i=0;i<16;i=i+1) 
			mem[i]=8'b00000000;
	end
	
	else
	begin
		if(ri) 
		begin
			mem[addr]<=dm;
		end
	end
end
assign bus=(ro)? mem[addr]:8'bz;
endmodule
