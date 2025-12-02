`define width 8
`define depth 16
`define  addr_width $clog2(`depth)
class mem_common;
	static string testname="Nwr_Nrd";
	static int N=3;
	static mailbox gen2bfm=new();
	static mailbox mon2cov=new();
	static mailbox mon2sbd=new();
	static int gen_count,bfm_count;
	static int matchings;
	static int mismatchings;
endclass
