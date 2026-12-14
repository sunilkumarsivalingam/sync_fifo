/*
Sequence is use to generate number of transactions and pass it to a mailbox.
*/
class sync_fifo_sequence;

    int unsigned number_of_transactions;
    mailbox #(sync_fifo_transaction) mbx;

    function new(int count, mailbox #(sync_fifo_transaction) inc_mbx);
        number_of_transactions = count;
        mbx = inc_mbx;
    endfunction

    task run();
        sync_fifo_transaction trn;

        // Send reset once
        trn = new();
        if (!trn.randomize() with {
            reset   == 1'b1;
            wr_en   == 1'b0;
            rd_en   == 1'b0;
            data_in == '0;
        })
            $fatal(1, "Reset randomization failed");

        mbx.put(trn);

        // Then generate normal traffic
        for (int unsigned i = 0; i < number_of_transactions; i++) begin
            trn = new();

            if (!trn.randomize())
                $fatal(1, "Normal randomization failed");

            mbx.put(trn);
        end
    endtask
endclass

/*
class sync_fifo_sequence_reset extends sync_fifo_sequence;

    function new();
        
    endfunction //new()
endclass //sync_fifo_sequence_reset extends superClass
*/