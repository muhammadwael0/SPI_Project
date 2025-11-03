package SPI_Wrapper_sequence_pkg;
    import uvm_pkg::*;
    import SPI_Wrapper_seq_item_pkg::*;
    `include "uvm_macros.svh"

    class SPI_Wrapper_reset_sequence extends uvm_sequence #(SPI_Wrapper_seq_item);
        `uvm_object_utils(SPI_Wrapper_reset_sequence)
        
        SPI_Wrapper_seq_item seq_item;

        function new(string name = "SPI_Wrapper_reset_sequence");
            super.new(name);
        endfunction

        task body;
            seq_item = SPI_Wrapper_seq_item::type_id::create("seq_item");
            
            start_item(seq_item);
            seq_item.rst_n = 0;
            finish_item(seq_item);

            start_item(seq_item);
            seq_item.rst_n = 1;
            finish_item(seq_item);

        endtask : body
    endclass : SPI_Wrapper_reset_sequence

    class SPI_Wrapper_write_only_sequence extends uvm_sequence #(SPI_Wrapper_seq_item);
        `uvm_object_utils(SPI_Wrapper_write_only_sequence)
        
        localparam TESTS = 30000;

        SPI_Wrapper_seq_item seq_item;

        function new(string name = "SPI_Wrapper_write_only_sequence");
            super.new(name);
        endfunction

        task body;
            seq_item = SPI_Wrapper_seq_item::type_id::create("seq_item");

            seq_item.constraint_mode(0);
            seq_item.reset_cons.constraint_mode(1);
            seq_item.SS_n_cons.constraint_mode(1);
            seq_item.write_only_follwed_write_cons.constraint_mode(1);

            repeat(TESTS) begin
                start_item(seq_item);

                if (seq_item.count_cycles !== 0) begin
                    seq_item.write_only_follwed_write_cons.constraint_mode(0);
                    seq_item.MOSI_data.rand_mode(0);
                end
                else begin
                    seq_item.write_only_follwed_write_cons.constraint_mode(1);
                    seq_item.MOSI_data.rand_mode(1);
                end

                assert(seq_item.randomize())
                else `uvm_error("RAND_FAIL", $sformatf("Randomization failed at write-only sequence"))

                finish_item(seq_item);
            end
        endtask : body
    endclass : SPI_Wrapper_write_only_sequence

    class SPI_Wrapper_read_only_sequence extends uvm_sequence #(SPI_Wrapper_seq_item);
        `uvm_object_utils(SPI_Wrapper_read_only_sequence)
        
        localparam TESTS = 10000;

        SPI_Wrapper_seq_item seq_item;

        function new(string name = "SPI_Wrapper_read_only_sequence");
            super.new(name);
        endfunction

        task body;
            seq_item = SPI_Wrapper_seq_item::type_id::create("seq_item");

            seq_item.constraint_mode(0);
            seq_item.reset_cons.constraint_mode(1);
            seq_item.SS_n_cons.constraint_mode(1);
            seq_item.read_only_follwed_read_cons.constraint_mode(1);
            seq_item.old_Mosi_data = seq_item.RD_ADD;

            repeat(TESTS) begin
                start_item(seq_item);

                if (seq_item.count_cycles !== 0) begin
                    seq_item.read_only_follwed_read_cons.constraint_mode(0);
                    seq_item.MOSI_data.rand_mode(0);
                end
                else begin
                    seq_item.read_only_follwed_read_cons.constraint_mode(1);
                    seq_item.MOSI_data.rand_mode(1);
                end

                assert(seq_item.randomize())
                else `uvm_error("RAND_FAIL", $sformatf("Randomization failed at read-only sequence"))

                if (~seq_item.rst_n) seq_item.old_Mosi_data = seq_item.RD_DAT;

                finish_item(seq_item);
            end
        endtask : body
    endclass : SPI_Wrapper_read_only_sequence

    class SPI_Wrapper_read_write_sequence extends uvm_sequence #(SPI_Wrapper_seq_item);
        `uvm_object_utils(SPI_Wrapper_read_write_sequence)
        
        localparam TESTS = 50000;

        SPI_Wrapper_seq_item seq_item;

        function new(string name = "SPI_Wrapper_read_write_sequence");
            super.new(name);
        endfunction

        task body;
            seq_item = SPI_Wrapper_seq_item::type_id::create("seq_item");

            seq_item.constraint_mode(0);
            seq_item.reset_cons.constraint_mode(1);
            seq_item.SS_n_cons.constraint_mode(1);
            seq_item.read_write_cons.constraint_mode(1);
            seq_item.old_Mosi_data = seq_item.WR_ADD;

            repeat(TESTS) begin
                start_item(seq_item);

                if (seq_item.count_cycles !== 0) begin
                    seq_item.read_write_cons.constraint_mode(0);
                    seq_item.MOSI_data.rand_mode(0);
                end
                else begin
                    seq_item.read_write_cons.constraint_mode(1);
                    seq_item.MOSI_data.rand_mode(1);
                end

                assert(seq_item.randomize())
                else `uvm_error("RAND_FAIL", $sformatf("Randomization failed at read-write sequence"))

                if (~seq_item.rst_n) seq_item.old_Mosi_data = seq_item.WR_ADD;

                finish_item(seq_item);
            end
        endtask : body
    endclass : SPI_Wrapper_read_write_sequence    
endpackage