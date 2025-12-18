module regs(clk,rst,din,ao,ld,bus,en);

input clk,rst,ld,en;
input [7:0] din;
output [7:0] ao,bus;
reg [7:0] sv;//stored_value

always @(posedge clk or posedge rst)
begin
if (rst)
	begin
	sv<=8'b00000000;
	end
else if (ld)
	begin
	sv<=din;
	end
end
assign bus=(en) ? sv : 8'bz;
assign ao=sv;
endmodule