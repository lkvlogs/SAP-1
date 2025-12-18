module acc(clk,clr,busi,ai,ao,buso,a);

input clk,clr,ai,ao;
input [7:0] busi ;
output [7:0] a,buso;
reg [7:0] sv;//stored_value

always @(posedge clk or posedge clr)
begin
if (clr)
	begin
	sv<=8'b00000000;
	end
else if (ai)
	begin
	sv<=busi;
	end
end
assign buso=(ao) ? sv : 8'bz;
assign a=sv;
endmodule