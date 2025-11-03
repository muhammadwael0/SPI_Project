package SPRAM_seq_item_pkg;
    import shared_pkg::*;
    import uvm_pkg::*;
    `include "uvm_macros.svh"

    class SPRAM_seq_item extends uvm_sequence_item;
        `uvm_object_utils(SPRAM_seq_item)
        
        parameter ADDR_SIZE = shared_pkg::ADDR_SIZE;
        
        localparam WR_ADD = shared_pkg::WR_ADD;
        localparam WR_DAT = shared_pkg::WR_DAT;
        localparam RD_ADD = shared_pkg::RD_ADD;
        localparam RD_DAT = shared_pkg::RD_DAT;

        rand bit [ADDR_SIZE+1:0] din;
        rand bit rst_n, rx_valid;

        bit [ADDR_SIZE+1:0] din_current;

        logic [ADDR_SIZE-1:0] dout;
        logic tx_valid;

        logic [ADDR_SIZE-1:0] dout_ref;
        logic tx_valid_ref;

        function new(string name = "SPRAM_seq_item");
            super.new(name);
        endfunction

        function string convert2string();
            return $sformatf("%s rst_n = 0b%b, din = 0h%h, rx_valid = 0b%b, dout = 0h%h, tx_valid = 0b%b",
                            super.convert2string(), rst_n, din, rx_valid, dout, tx_valid);
        endfunction

        function string convert2string_stimulus();
            return $sformatf("%s rst_n = 0b%b, din = 0h%h, rx_valid = 0b%b", super.convert2string(), rst_n, din, rx_valid);
        endfunction

        function void post_randomize();
            din_current = din;
        endfunction

        // constraints
        constraint reset_cons {
            rst_n dist {0:=2, 1:=98};
        }  
        constraint rx_valid_cons {
            rx_valid dist {0:=5, 1:=95};
        }    
        constraint write_only_follwed_write_cons {
            din[ADDR_SIZE+1:ADDR_SIZE] inside {WR_ADD, WR_DAT};
            (din_current[ADDR_SIZE+1:ADDR_SIZE] == WR_ADD) -> (din[ADDR_SIZE+1:ADDR_SIZE] inside {WR_ADD, WR_DAT});
        }   
        constraint read_only_follwed_read_cons {
            din[ADDR_SIZE+1:ADDR_SIZE] inside {RD_ADD, RD_DAT};
            (din_current[ADDR_SIZE+1:ADDR_SIZE] == RD_ADD) -> (din[ADDR_SIZE+1:ADDR_SIZE] == RD_DAT);
            (din_current[ADDR_SIZE+1:ADDR_SIZE] == RD_DAT) -> (din[ADDR_SIZE+1:ADDR_SIZE] == RD_ADD);
        }  
        constraint read_write_cons {
            (din_current[ADDR_SIZE+1:ADDR_SIZE] == WR_ADD) -> (din[ADDR_SIZE+1:ADDR_SIZE] inside {WR_ADD, WR_DAT});
            (din_current[ADDR_SIZE+1:ADDR_SIZE] == WR_DAT) -> (din[ADDR_SIZE+1:ADDR_SIZE] dist {WR_ADD:=40, RD_ADD:=60});
            (din_current[ADDR_SIZE+1:ADDR_SIZE] == RD_ADD) -> (din[ADDR_SIZE+1:ADDR_SIZE] == RD_DAT);
            (din_current[ADDR_SIZE+1:ADDR_SIZE] == RD_DAT) -> (din[ADDR_SIZE+1:ADDR_SIZE] dist {RD_ADD:=40, WR_ADD:=60});
        } 

    endclass : SPRAM_seq_item
endpackage