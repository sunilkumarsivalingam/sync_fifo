class sync_fifo_environment;

    virtual sync_fifo_intf.TB env_vif;

    // Declaration of Mailbox
    mailbox #(sync_fifo_transaction) sqr_drv_mbx;
    mailbox #(sync_fifo_transaction) mon_prd_mbx;
    mailbox #(sync_fifo_transaction) mon_sb_mbx;
    mailbox #(sync_fifo_transaction) prd_sb_mbx;

    // Class declaration
    sync_fifo_driver drv;
    sync_fifo_monitor mon;
    sync_fifo_predictor prd;
    sync_fifo_scoreboard sb;

    //Connections
    function new(virtual sync_fifo_intf.TB inc_vif);
        //Passing Interface to vif
        env_vif = inc_vif;
        
        //Creating empty objects
        sqr_drv_mbx = new();
        mon_prd_mbx = new();
        mon_sb_mbx = new();
        prd_sb_mbx = new();
        
        // Connections
        drv = new(inc_vif, sqr_drv_mbx);
        mon = new(inc_vif, mon_prd_mbx, mon_sb_mbx);
        prd = new(mon_prd_mbx, prd_sb_mbx);
        sb = new(prd_sb_mbx, mon_sb_mbx);
    endfunction

    // Task
    task run();
        fork
            drv.run();
            mon.run();
            prd.run();
            sb.run();
        join_none
    endtask
endclass