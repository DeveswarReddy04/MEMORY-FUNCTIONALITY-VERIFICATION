/*`include "mem.v"
`include "mem_common.sv"
`include "mem_tx.sv"
`include "mem_gen.sv"
`include "mem_intrf.sv"
`include "mem_bfm.sv"
`include "mem_mon.sv"
`include "mem_cov.sv"
`include "mem_agent.sv"
`include "mem_sbd.sv"
`include "mem_env.sv"*/

module tb;
	reg clk,res;
	mem_intrf pif(clk,res);
	memory dut (.clk(pif.clk),
				.res(pif.res),
				.wr_rd(pif.wr_rd),
				.wdata(pif.wdata),
				.rdata(pif.rdata),
				.addr(pif.addr),
				.valid(pif.valid),
				.ready(pif.ready));
	always #5 clk=~clk;
	mem_env e;
	initial begin
		clk=0;
		res=1;
		repeat(2)@(posedge clk);
		res=0;
		e=new();
		e.run();
		end
	initial begin
	//	$dumpfiles("tb.vcd");
	//	$dumpvars;
		if(mem_common::matchings!=0&&mem_common::mismatchings==0)begin
			$display("test passed");
			$display("matchings=%0d,mismatchings=%0d",mem_common::matchings,mem_common::mismatchings);
		end
		else begin
			$display("test passed");
			$display("matchings=%0d,mismatchings=%0d",mem_common::matchings,mem_common::mismatchings);
		end

		#30;
		wait(mem_common::gen_count==mem_common::bfm_count);
		#50;
		$finish;

	end
endmodule
