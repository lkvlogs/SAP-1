module id(input[3:0] oc ,input[6:1] t, output reg [1:0]pm ,output reg po,ro,ri,mi,ai,ao,bi,ii,io,sr,oi,su,ado);

always @(*)begin
	{po,ro,ri,mi,ai,ao,bi,ii,io,sr,oi,su,ado}=13'b0;
	pm=2'b00;

	if(t[1]) begin
	po=1;
	mi=1;
	end
 
	if(t[2]) begin
	ro=1;
	ii=1;
	pm=2'b01;
	end
	
	case (oc) 
		4'b0001:begin
			if(t[3]) begin
			io=1;
			mi=1;
			end	
			
			if(t[4]) begin
			ro=1;	
			ai=1;
			end

			if(t[5]) begin
			sr=1;
			end
		end
		
		4'b0010:begin
			if(t[3]) begin
			io=1;
			mi=1;
			end	
			
			if(t[4]) begin
			ro=1;	
			bi=1;
			end

			if(t[5]) begin
			ado=1;
			ai=1 ;	
			sr=1;
			end
		end

		4'b0100:begin
			if(t[3]) begin
			io=1;
			mi=1;
			end	
			
			if(t[4]) begin
			ao=1;	
			ri=1;
			end

			if(t[5]) begin
			sr=1;
			end
		end

		4'b1110:begin
			if(t[3]) begin
			ao=1;
			oi=1;
			end	
			
			if(t[4]) begin
			sr=1;
			end
		end

		4'b1111:begin
			if(t[3]) begin
			sr=1;
			end
		end

		4'b1100:begin
			if(t[3]) begin
			io=1;
			sr=1;
			pm=2'b11;
			
			end			
		end
	endcase
end
endmodule		