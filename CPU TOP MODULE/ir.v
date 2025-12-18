module ir(clk,clr,ro,ii,bus,io,oc);

input clk,clr,ii,io;
input [7:0] ro;
output [3:0] oc;
output [7:0] bus;
reg [7:0] sv;//stored_value

always @(posedge clk or posedge clr)
begin
if (clr)
	begin
	sv<=8'b00000000;
	end
else if (ii)
	begin
	sv<=ro;
	end
end
assign bus[3:0]=(io) ? sv[3:0] : 4'bz;
assign bus[7:4] = 4'bz;
assign oc = sv[7:4];
endmodule