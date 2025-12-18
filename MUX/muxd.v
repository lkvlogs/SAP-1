module muxd(input[7:0] mdi,madi ,input s ,output[7:0] do);


assign do=(s)?mdi:madi;

endmodule