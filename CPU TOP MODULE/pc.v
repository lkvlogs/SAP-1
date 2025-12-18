module pc(input clk,clr,po,s,input [3:0] din,input [1:0]pm ,output [3:0] o);//po-> bus out enable

reg [3:0]cn;
always @(posedge clk or posedge clr) begin
	if(clr) begin
		cn<=4'b0000;
	end
	else if (!s) begin
		case(pm)
		2'b00:cn<=cn;
		2'b01:cn<=cn+1;
		2'b10:cn<=cn-1;
		2'b11:cn<=din;
		endcase
	end
end 
assign o=(po)? cn:4'bz;
endmodule