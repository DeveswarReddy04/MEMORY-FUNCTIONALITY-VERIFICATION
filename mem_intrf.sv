interface mem_intrf(input reg clk,res);
	bit wr_rd,ready,valid;
	bit[`addr_width-1:0]addr;
	bit[`width-1:0]rdata,wdata;
	clocking bfm_cb@(posedge clk);
		default input #0 output #1;
		input ready,rdata;
		output wr_rd,wdata,valid,addr;
	endclocking
	clocking mon_cb@(posedge clk);
		default input #1;	
		input ready,rdata,wr_rd,wdata,valid,addr;
	endclocking


endinterface


