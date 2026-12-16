module sync_fifo_tb;

    timeunit 1ns;
    timeprecision 1ps;

    import sync_fifo_pkg::*;

    sync_fifo_intf fifo_intf();

    //DUT Instantiation
    sync_fifo sync_fifo_DUT(
        .fifo_intf(fifo_intf)
    );

    //DUT Instantiation for Assertions
    sync_fifo_assertions sync_fifo_assertions_i(
        .fifo_intf(fifo_intf)
    );

    sync_fifo_test test = null;
    int unsigned transaction_count;
    string test_name;

    /* Clock Generation - 100 Mhz */
    initial begin
        fifo_intf.clk = 1'b0;
        forever #5 fifo_intf.clk = ~fifo_intf.clk;
    end

    initial begin

        if(!$value$plusargs("NUM_TRANSACTIONS=%d",transaction_count)) begin
            transaction_count = 20;
        end

        if(!$value$plusargs("TEST_NAME=%s",test_name)) begin
            test_name = "sanity_test";
        end
        
        $display("Starting Test : %s with %0d Transactions", test_name, transaction_count);
        
        test = new(fifo_intf, transaction_count);
        test.run();
    end

endmodule