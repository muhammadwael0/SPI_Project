package SPI_Wrapper_seq_item_pkg;
    import uvm_pkg::*;
    `include "uvm_macros.svh"

    class SPI_Wrapper_seq_item extends uvm_sequence_item;
        `uvm_object_utils(SPI_Wrapper_seq_item)
        
        localparam bit [2:0] WR_ADD = 3'b000;
        localparam bit [2:0] WR_DAT = 3'b001;
        localparam bit [2:0] RD_ADD = 3'b110;
        localparam bit [2:0] RD_DAT = 3'b111;

        int count_cycles = 0;

        rand bit [10:0] MOSI_data;

        rand bit rst_n, SS_n;

        logic MOSI;
        bit [2:0] old_Mosi_data;

        logic MISO, MISO_ref;

        function new(string name = "SPI_Wrapper_seq_item");
            super.new(name);
        endfunction

        function string convert2string();
            return $sformatf("%s rst_n = 0b%b, SS_n = 0b%b, MOSI = 0b%b, MISO = 0b%b", super.convert2string(), rst_n, SS_n, MOSI, MISO);
        endfunction

        function string convert2string_stimulus();
            return $sformatf("%s rst_n = 0b%b, SS_n = 0b%b, MOSI = 0b%b", super.convert2string(), rst_n, SS_n, MOSI);
        endfunction

        function void pre_randomize();
            count_cycles++;

        endfunction

        function void post_randomize();
            if ((count_cycles == 14 && MOSI_data[10:8] != RD_DAT) || (count_cycles == 24 && MOSI_data[10:8] == RD_DAT) || rst_n == 0 || SS_n == 1) begin
                count_cycles = 0;
            end
            if (count_cycles <= 12 && count_cycles > 1)
                MOSI = MOSI_data[(12 - count_cycles)];
            else
                MOSI = 1'b0;

            old_Mosi_data = MOSI_data[10:8];
        endfunction

        // constraints
        constraint reset_cons {
            rst_n dist {0:=2, 1:=98};
        }   
        
        constraint SS_n_cons {
            if (rst_n == 1) {
                if (MOSI_data[10:8] == 3'b111) {
                    (count_cycles % 24 == 0) -> (SS_n == 1);
                    (count_cycles % 24 != 0) -> (SS_n == 0);
                }
                else {
                    (count_cycles % 14 == 0) -> (SS_n == 1);
                    (count_cycles % 14 != 0) -> (SS_n == 0);
                }
            }
            else {
                SS_n == 1;
            }
        }   
 
        constraint write_only_follwed_write_cons {
            MOSI_data[10:8] inside {WR_ADD, WR_DAT};
        } 
          
        constraint read_only_follwed_read_cons {
            MOSI_data[10:8] inside {RD_ADD, RD_DAT};

            (old_Mosi_data == RD_ADD) -> MOSI_data[10:8] == RD_DAT;
            (old_Mosi_data == RD_DAT) -> MOSI_data[10:8] == RD_ADD;
        }  

        constraint read_write_cons {
            MOSI_data[10:8] inside {WR_ADD, WR_DAT, RD_ADD, RD_DAT};

            (old_Mosi_data == WR_ADD) -> (MOSI_data[10:8] inside {WR_ADD, WR_DAT});
            (old_Mosi_data == WR_DAT) -> MOSI_data[10:8] dist {WR_ADD:=40, RD_ADD:=60};
            (old_Mosi_data == RD_ADD) -> (MOSI_data[10:8] == RD_DAT);
            (old_Mosi_data == RD_DAT) -> MOSI_data[10:8] dist {RD_ADD:=40, WR_ADD:=60};
        } 

    endclass : SPI_Wrapper_seq_item
endpackage