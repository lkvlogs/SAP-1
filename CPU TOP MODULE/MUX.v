module mux(input[3:0] maddr,mo ,input s,mwr,dri,output ri ,output[3:0] addr,input[7:0] mdi,bus,output[7:0] dm);


assign addr=(s)?maddr:mo;
assign dm=(s)?mdi:bus;
assign ri=(s)?mwr:dri;
endmodule
