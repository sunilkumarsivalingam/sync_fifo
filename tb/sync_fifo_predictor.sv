class sync_fifo_predictor;

    mailbox #(sync_fifo_transaction) mon_prd_mbx;
    mailbox #(sync_fifo_transaction) prd_sb_mbx;

    //Memory
    logic [DATA_WIDTH-1:0] ref_mem [$];
    int unsigned occupancy = 0;
    bit full_before = 1'b0;
    bit empty_before = 1'b0;
    logic [DATA_WIDTH-1:0] expected_data_out = '0;

    function new(mailbox #(sync_fifo_transaction) inc_mbx_p, mailbox #(sync_fifo_transaction) inc_mbx_s);
        mon_prd_mbx = inc_mbx_p;
        prd_sb_mbx = inc_mbx_s;
    endfunction

    task run();
        sync_fifo_transaction trn_p;
        sync_fifo_transaction trn_s;

        forever begin
            mon_prd_mbx.get(trn_p);
            trn_s = new("Predictor");

            // Prediction for full and empty flag
            full_before = (occupancy == DEPTH);
            empty_before = (occupancy == 0);

            //reset condition
            if (trn_p.reset) begin
                occupancy = '0;
                expected_data_out = '0;
                ref_mem.delete();
            end
            else begin

                // Prediction for Write
                if (trn_p.wr_en == 1 && full_before != 1) begin
                    ref_mem.push_back(trn_p.data_in);
                    occupancy++;
                end
                
                // Prediction for Read
                if ((trn_p.rd_en == 1 && empty_before != 1)) begin
                    expected_data_out = ref_mem.pop_front();
                    occupancy--;
                end
            end

            // Prediction for full and empty flag
            trn_s.full = (occupancy == DEPTH);
            trn_s.empty = (occupancy == 0);

            //So that we have last known value if no write or read happens.
            trn_s.data_out = expected_data_out;

            //For comparing the Input Signals
            trn_s.reset   = trn_p.reset;
            trn_s.wr_en   = trn_p.wr_en;
            trn_s.rd_en   = trn_p.rd_en;
            trn_s.data_in = trn_p.data_in;

            prd_sb_mbx.put(trn_s);
        end
    endtask

endclass