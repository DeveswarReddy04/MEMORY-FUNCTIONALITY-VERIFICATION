class mem_sbd;
	mem_tx tx;
	int arr[];
	int value;
	task run();
		//$display("sbd_function done");
		mem_common::mon2sbd.get(tx);
		tx.print("sbd_tx");
		if(tx.wr_rd==1)begin
			arr[tx.addr]=tx.wdata;
		end
		if(tx.wr_rd==0)begin
			if(arr[tx.addr]==tx.rdata)begin
				mem_common::matchings++;
			end
			else mem_common::mismatchings++;
		end
	endtask
endclass
