/*
Sequence is use to generate number of transactions and pass it to a mailbox.
*/
class sync_fifo_sequence;

    int unsigned number_of_transactions;
    mailbox #(sync_fifo_transaction) trn_mbx;

    function new(int count, mailbox #(sync_fifo_transaction) inc_mbx);
        number_of_transactions = count;
        trn_mbx = inc_mbx;
    endfunction

    task run();
        sync_fifo_transaction trn;

        // Then generate normal traffic
        for (int unsigned i = 0; i < number_of_transactions; i++) begin
            trn = new("Random Sequence");

            if (!trn.randomize()) begin
                $fatal(1, "Normal randomization failed");
            end

            trn_mbx.put(trn);
        end
    endtask
endclass

class sync_fifo_sequence_reset extends sync_fifo_sequence;

    function new(mailbox #(sync_fifo_transaction) inc_mbx);
        super.new(1, inc_mbx);
    endfunction

    task run();
        sync_fifo_transaction trn;

        trn = new("Reset Sequence");

        if (!trn.randomize() with {
            reset   == 1'b1;
            wr_en   == 1'b0;
            rd_en   == 1'b0;
            data_in == '0;
        }) begin
            $fatal(1, "Reset randomization failed");
        end
        
        trn_mbx.put(trn);
    endtask

endclass

class sync_fifo_sequence_write_overflow extends sync_fifo_sequence;
    
    function new(mailbox #(sync_fifo_transaction) inc_mbx);
        super.new((2*DEPTH)+1, inc_mbx);                      // Depth Times Write + 1 Overflow Write + Depth Times Read
    endfunction

    task run();
        sync_fifo_transaction trn;

        valid_write();
        trn = new("Overflow Sequence - Error Injection");
        if (!trn.randomize() with {
            reset   == 1'b0;
            wr_en   == 1'b1;
            rd_en   == 1'b0;
            data_in == 8'hEE;
        }) begin
            $fatal(1, "Overflow transaction randomization failed");
        end
        trn_mbx.put(trn);
        valid_read();
    endtask

    task valid_write();
        sync_fifo_transaction trn;

        for (int unsigned i = 0; i < DEPTH; i++) begin
            trn = new("Overflow Sequence - Valid Write");
            
            if(!trn.randomize() with {
                reset == 1'b0;
                wr_en == 1'b1;
                rd_en == 1'b0;
            }) begin
                $fatal(1, "Valid Write randomization failed");
            end

            trn_mbx.put(trn);
        end
    endtask
    
    task valid_read();
        sync_fifo_transaction trn;

        for (int unsigned i = 0; i < DEPTH; i++) begin
            trn = new("Overflow Sequence - Valid Read");
            
            if (!trn.randomize() with {
                reset == 1'b0;
                wr_en == 1'b0;
                rd_en == 1'b1;
            }) begin
                $fatal(1, "Valid Read randomization failed");
            end

            trn_mbx.put(trn);
        end
    endtask


endclass //className extends superClass