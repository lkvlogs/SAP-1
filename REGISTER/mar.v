module mar(clk,clr,din,mo,mi);

input clk,clr,mi;
input [3:0] din;
output [3:0] mo;
reg [3:0] sv;//stored_value

always @(posedge clk or posedge clr)
begin
if (clr)
	begin
	sv<=4'b0000;
	end
else if (mi)
	begin
	sv<=din;
	end
end
assign mo=sv;
endmodule