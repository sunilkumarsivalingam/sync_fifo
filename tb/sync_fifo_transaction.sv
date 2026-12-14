/*
Fifo Transaction consists of transaction items.
It has all the signals that needs to be drived to DUT
*/
import sync_fifo_pkg::*;

class sync_fifo_transaction;

    rand logic [DATA_WIDTH-1:0]data_in;
    rand logic rd_en;
    rand logic wr_en;
    rand logic reset;

    //Observed DUT outputs
    logic [DATA_WIDTH-1:0]data_out;
    logic full;
    logic empty;

    static int i = 0;

    function new(string name = "Synchronous FIFO Transaction");
        i++;
        $display("Transcation %0d is Created for %s.",i,name);
    endfunction

    // Only even Numbers
    constraint data_c {
        data_in % 2 == 0;
    }

    //Contraint for 60% of read and 60% write
    constraint wr_rd_c {
        wr_en dist {1:=6, 0:=4};
        rd_en dist {1:=6, 0:=4};
    }

    //constraint for 90% reset = 0 and 10% reset = 1
    constraint reset_c {
        soft reset == 1'b0;
    };

endclass