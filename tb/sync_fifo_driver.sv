/*
    Driver fetches all the transaction in the mailbox and passes it to the interface. Which is later passed to DUT.
*/

class sync_fifo_driver;

    virtual sync_fifo_intf.TB fifo_intf;
    mailbox #(sync_fifo_transaction) sqr_drv_mbx;

    function new(virtual sync_fifo_intf.TB vif, mailbox #(sync_fifo_transaction)inc_mbx);
        fifo_intf = vif;
        sqr_drv_mbx = inc_mbx;
    endfunction

    task run();

        sync_fifo_transaction trn;
        
        fifo_intf.txn_valid = 1'b0;
        fifo_intf.reset = 1'b0;
        fifo_intf.wr_en = 1'b0;
        fifo_intf.rd_en = 1'b0;
        fifo_intf.data_in = '0;

        forever begin
            sqr_drv_mbx.get(trn);
            @(negedge fifo_intf.clk) begin
                fifo_intf.txn_valid = 1'b1; //Soley controlled in TB
                fifo_intf.reset = trn.reset;
                fifo_intf.wr_en = trn.wr_en;
                fifo_intf.data_in = trn.data_in;
                fifo_intf.rd_en = trn.rd_en;
            end

            /*
            * Deassert control signals after each transaction.
            *
            * This simple driver uses blocking mailbox get(), so it does not know
            * whether another transaction is immediately available. Deasserting here
            * prevents the DUT from repeating the previous transaction while the
            * driver waits for the next one.
            *
            * This introduces an idle cycle between transactions. In a back-to-back
            * driver, deassertion is required only when no next transaction is available.
            */
            
            @(negedge fifo_intf.clk) begin
            fifo_intf.txn_valid = 1'b0;
            fifo_intf.reset     = 1'b0;
            fifo_intf.wr_en     = 1'b0;
            fifo_intf.rd_en     = 1'b0;
            end
            
        end
    endtask

endclass