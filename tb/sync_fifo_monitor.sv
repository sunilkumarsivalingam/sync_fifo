class sync_fifo_monitor;

    virtual sync_fifo_intf.TB fifo_intf;
    mailbox #(sync_fifo_transaction) mon_prd_mbx;
    mailbox #(sync_fifo_transaction) mon_sb_mbx;
    mailbox #(sync_fifo_transaction) mon_cov_mbx;

    function new(
            virtual sync_fifo_intf.TB vif, 
            mailbox #(sync_fifo_transaction) inc_mbx_p, 
            mailbox #(sync_fifo_transaction) inc_mbx_s, 
            mailbox #(sync_fifo_transaction) inc_mbx_c
        );
        fifo_intf = vif;
        mon_prd_mbx = inc_mbx_p;
        mon_sb_mbx = inc_mbx_s;
        mon_cov_mbx = inc_mbx_c;

    endfunction

    task run();

        sync_fifo_transaction trn;
    
        forever begin
            @(posedge fifo_intf.clk) begin
                if(fifo_intf.txn_valid) begin
                    trn = new("Monitor");
                    
                    trn.data_in = fifo_intf.data_in;
                    trn.wr_en = fifo_intf.wr_en;
                    trn.rd_en = fifo_intf.rd_en;
                    trn.reset = fifo_intf.reset;

                    //Wait for DUT to enter NBA Region
                    #1step;

                    //Pout Operation DUT outputs
                    trn.data_out = fifo_intf.data_out;
                    trn.full = fifo_intf.full;
                    trn.empty = fifo_intf.empty;

                    mon_prd_mbx.put(trn);
                    mon_sb_mbx.put(trn);
                    mon_cov_mbx.put(trn);
                end
            end
        end
    endtask

endclass