class mem_agent;
	mem_gen g;
	mem_bfm b;
	mem_mon m;
	mem_cov c;
	task run();
		//$display("agent functionality done");
		g=new();
		b=new();
		m=new();
		c=new();
		fork 
			g.run();
			b.run();
			m.run();
			c.run();
		join
	endtask
endclass
