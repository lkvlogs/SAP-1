module regb(clk,clr,busi,b,bi);

input clk,clr,bi;
input [7:0] busi;
output [7:0] b;
reg [7:0] sv;//stored_value

always @(posedge clk or posedge clr)
begin
if (clr)
	begin
	sv<=8'b00000000;
	end
else if (bi)
	begin
	sv<=busi;
	end
end
assign b=sv;
endmodule