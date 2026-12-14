class sync_fifo_test;

    virtual sync_fifo_intf.TB test_vif;
    sync_fifo_sequence sqr;
    sync_fifo_environment env;

    int unsigned transaction_count;

    function new(virtual sync_fifo_intf.TB inc_vif, int unsigned inc_count);
        test_vif = inc_vif;
        transaction_count = inc_count;
        env = new(test_vif);
        sqr = new(transaction_count, env.sqr_drv_mbx);
    endfunction

    task run();
            env.run();
            sqr.run();
            wait (env.sb.checked_count == transaction_count);
            $display("================================");
            $display("TEST COMPLETED");
            $display("Total checked : %0d", env.sb.checked_count);
            $display("Passed        : %0d", env.sb.pass_count);
            $display("Failed        : %0d", env.sb.fail_count);
            $display("================================");

            $finish;
    endtask

endclass