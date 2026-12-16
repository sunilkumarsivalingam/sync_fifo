class sync_fifo_coverage;

    mailbox #(sync_fifo_transaction) mon_cov_mbx;
    sync_fifo_transaction trn;

    covergroup sync_fifo_cg;

        option.per_instance = 1;
        
    //Inputs
        //Reset Signal
        cp_reset: coverpoint trn.reset{
            bins reset_not_active = {1'b0};
            bins reset_active = {1'b1};
        }

        //Write Signal
        cp_wr_en: coverpoint trn.wr_en{
            bins write_not_active = {1'b0};
            bins write_active = {1'b1};
        }

        //Read Signal
        cp_rd_en: coverpoint trn.rd_en{
            bins read_not_active = {1'b0};
            bins read_active = {1'b1};
        }

        //Input Data
        cp_data_in: coverpoint trn.data_in{
            bins data_in_zero = {0};
            bins data_in_mid[4] = {[1:254]};
            bins data_in_max = {255};
        }

    //Outputs
        //Full Signal
        cp_full: coverpoint trn.full{
            bins not_full = {1'b0};
            bins full = {1'b1};
        }

        //Empty Signal
        cp_empty: coverpoint trn.empty{
            bins not_empty = {1'b0};
            bins empty = {1'b1};
        }

        //Output Data
        cp_data_out: coverpoint trn.data_out{
            bins data_out_zero = {0};
            bins data_out_mid[4] = {[1:254]};
            bins data_out_max = {255};
        }

        cp_cross_wr_rd: cross cp_wr_en, cp_rd_en;
    endgroup
    // End of Covergroup - sync_fifo_cg

    function new(mailbox #(sync_fifo_transaction) inc_mbx);
        mon_cov_mbx = inc_mbx;
        sync_fifo_cg = new();
    endfunction

    task run();

        forever begin
            mon_cov_mbx.get(trn);
            sync_fifo_cg.sample();
        end

    endtask

endclass