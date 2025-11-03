package SPI_Slave_seq_item_pkg;
    import uvm_pkg::*;
    import shared_pkg::*;
    `include "uvm_macros.svh"

    class SPI_Slave_seq_item extends uvm_sequence_item;
        `uvm_object_utils(SPI_Slave_seq_item)
        
        static int count_cycles = 0;

        rand bit [10:0] MOSI_data;
        bit [2:0] valid_comps[4] = '{3'b000, 3'b001, 3'b110, 3'b111};

        rand bit rst_n, SS_n, tx_valid;
        rand bit [7:0] tx_data;

        logic MOSI;
        logic [9:0] rx_data;
        logic rx_valid, MISO;

        logic [9:0] rx_data_ref;
        logic rx_valid_ref, MISO_ref;

        function new(string name = "SPI_Slave_seq_item");
            super.new(name);
        endfunction

        function string convert2string();
            return $sformatf("%s rst_n = 0b%b, SS_n = 0b%b, MOSI = 0b%b, tx_valid = 0b%b, tx_data = 0h%h,
                            MISO = 0b%b, rx_valid = 0b%b, rx_data = 0h%h", super.convert2string(), rst_n, SS_n, MOSI,
                            tx_valid, tx_data, MISO, rx_valid, rx_data);
        endfunction

        function string convert2string_stimulus();
            return $sformatf("%s rst_n = 0b%b, SS_n = 0b%b, MOSI = 0b%b, tx_valid = 0b%b, tx_data = 0h%h", 
                            super.convert2string(), rst_n, SS_n, MOSI, tx_valid, tx_data);
        endfunction

        function void pre_randomize();
            if (count_cycles !== 0) begin
                this.MOSI_data.rand_mode(0);
            end
            else begin
                this.MOSI_data.rand_mode(1);
            end
            if (MOSI_data[10:8] == 3'b111)
                this.tx_data.rand_mode(0);
            else
                this.tx_data.rand_mode(1);
            
            count_cycles++;

        endfunction

        function void post_randomize();
            if ((count_cycles == 14 && MOSI_data[10:8] != 3'b111) || (count_cycles == 24 && MOSI_data[10:8] == 3'b111) || rst_n == 0 || SS_n == 1) begin
                count_cycles = 0;
            end
            if (count_cycles <= 12 && count_cycles > 1)
                MOSI = MOSI_data[(12 - count_cycles)];
            else
                MOSI = 1'b0;
        endfunction

        // constraints
        constraint reset_cons {
            rst_n dist {0:=2, 1:=98};
        }   

        constraint MOSI_cons {
            MOSI_data[10:8] inside {valid_comps};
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

        constraint tx_valid_cons {
            if ((MOSI_data[10:8] == 3'b111) && (count_cycles >= 14))
                tx_valid == 1;
            else
                tx_valid == 0;
        } 

    endclass : SPI_Slave_seq_item
endpackage