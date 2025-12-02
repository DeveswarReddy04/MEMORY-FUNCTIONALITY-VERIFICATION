`define width 8
`define depth 16
`define addr_width $clog2(`depth)
module memory(clk,res,wr_rd,wdata,rdata,addr,valid,ready);
input clk,res,wr_rd,valid;
input [`width-1:0]wdata;
input [`addr_width-1:0]addr;
output reg [`width-1:0]rdata;
output reg ready;
reg[`width-1:0]mem[`depth-1:0];
integer i;
always@(posedge clk)begin
	if(res==1)begin
 	 rdata=0;
 	 ready=0;
 	 for(i=0;i<`depth;i=i+1)
 	 mem[i]=0;
    end
    else begin
	  if(valid==1)begin
 	  ready=1;
	  if(wr_rd==1)mem[addr]=wdata;
 	  else rdata=mem[addr];
	  end
 	  else ready=0;
   end
end
endmodule



