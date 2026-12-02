module top (input clk,clr,mwr,s,input[3:0] maddr,input[7:0] mdi,output [7:0]op);

wire [7:0] bus,a,b,dm;
wire [3:0] oc,mo,addr;
wire [6:1] t;
wire [1:0] pm;
wire po, ro, ri,dri, ai, ao, bi, ii, io, sr, oi, su, ado,mawr,mi;

id decoder(.po(po),.ro(ro),.ri(dri),.mi(mi),.ai(ai),.ao(ao),.bi(bi),.ii(ii),.io(io),.sr(sr),.oi(oi),.su(su),.ado(ado),.pm(pm),.t(t),.oc(oc));

pc conter(.s(s),.o(bus[3:0]),.pm(pm),.din(bus[3:0]),.clk(clk),.clr(clr),.po(po));

alu lu(.a(a),.b(b),.su(su),.bus(bus),.ado(ado));

seq sequencer(.clk(clk),.clr(clr),.t(t),.sr(sr),.s(s));

mar mr(.clk(clk),.clr(clr),.mi(mi),.mo(mo),.din(bus[3:0]));

acc rega(.clk(clk),.clr(clr),.busi(bus),.buso(bus),.ai(ai),.ao(ao),.a(a));

regb reb(.clk(clk),.clr(clr),.busi(bus),.bi(bi),.b(b));

opr opr(.clk(clk),.clr(clr),.busi(bus),.op(op),.oi(oi)); 

ir ireg(.clk(clk),.clr(clr),.ro(bus),.bus(bus),.oc(oc),.io(io),.ii(ii));

mux mux(.bus(bus),.mwr(mwr),.maddr(maddr),.mdi(mdi),.mo(mo),.s(s),.ri(ri),.dm(dm),.dri(dri),.addr(addr));

ram ram (.clk(clk),.clr(clr),.ri(ri),.ro(ro),.addr(addr),.dm(dm),.bus(bus));


endmodule
