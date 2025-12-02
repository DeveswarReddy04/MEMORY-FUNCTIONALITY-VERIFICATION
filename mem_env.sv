class mem_env;
	mem_agent a;
	mem_sbd s;
	task run();
		//$display("env happend");
		a=new();
		s=new();
		fork 
			a.run();
			s.run();
		join
	endtask
endclass
