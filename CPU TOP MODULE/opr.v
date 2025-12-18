module opr(clk,clr,busi,op,oi);

input clk,clr,oi;
input [7:0] busi;
output [7:0] op;
reg [7:0] sv;//stored_value

always @(posedge clk or posedge clr)
begin
if (clr)
	begin
	sv<=8'b00000000;
	end
else if (oi)
	begin
	sv<=busi;
	end
end
assign op=sv;
endmodule