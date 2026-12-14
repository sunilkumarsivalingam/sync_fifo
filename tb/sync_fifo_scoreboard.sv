class sync_fifo_scoreboard;

    int unsigned checked_count = 0;
    int unsigned pass_count    = 0;
    int unsigned fail_count    = 0;

    mailbox #(sync_fifo_transaction) predictor_mbx;
    mailbox #(sync_fifo_transaction) scoreboard_mbx;

    function new(mailbox #(sync_fifo_transaction) inc_mbx_p, mailbox #(sync_fifo_transaction) inc_mbx_s);
        predictor_mbx = inc_mbx_p;
        scoreboard_mbx = inc_mbx_s;
    endfunction

    task run();
        sync_fifo_transaction trn_actual;
        sync_fifo_transaction trn_expected;

        forever begin
            predictor_mbx.get(trn_expected);
            scoreboard_mbx.get(trn_actual);

            if ((trn_actual.data_out === trn_expected.data_out) &&
                    (trn_actual.full === trn_expected.full) &&
                        (trn_actual.empty === trn_expected.empty)
                    ) begin
                        pass_count++;
                        $display(
                            "PASS: wr_en=%0b rd_en=%0b data_in=0x%0h | data_out=0x%0h full=%0b empty=%0b",
                            trn_actual.wr_en,
                            trn_actual.rd_en,
                            trn_actual.data_in,
                            trn_actual.data_out,
                            trn_actual.full,
                            trn_actual.empty
                        );
                        
            end
            else begin
                    fail_count++;
                    print_comparison(trn_expected, trn_actual);  
            end
            checked_count++;
        end
    endtask

    function print_comparison(sync_fifo_transaction expected, sync_fifo_transaction actual);
        $display("+------------------+------------+------------+");
        $display("| Transaction Item | Expected   | Actual     |");
        $display("+------------------+------------+------------+");
        $display("| reset            |    %-1b       |    %b       |", expected.reset, actual.reset);
        $display("| wr_en            |    %-1b       |    %b       |", expected.wr_en, actual.wr_en);
        $display("| rd_en            |    %-1b       |    %b       |", expected.rd_en, actual.rd_en);
        $display("| data_in          |    %d     |    %d     |", expected.data_in, actual.data_in);
        $display("| data_out         |   %d      |   %d      |", expected.data_out, actual.data_out);
        $display("| full             |    %-1b       |    %b       |", expected.full, actual.full);
        $display("| empty            |    %-1b       |    %b       |", expected.empty, actual.empty);
        $display("+------------------+------------+------------+");
    endfunction

endclass