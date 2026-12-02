module alu(a,b,su,ado,bus);
input[7:0] a,b;
input su,ado;//ado->op on bus
output [7:0] bus;
reg [7:0] result ;


always @(*) 
begin 
	if (su)
		begin
			result=a-b;
	end
	else
		begin
			result=a+b;
	end 
end 
 
assign bus = (ado)? result : 8'bz;

endmodule
