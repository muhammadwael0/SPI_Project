package SPRAM_sequence_pkg;
    import uvm_pkg::*;
    import SPRAM_seq_item_pkg::*;
    `include "uvm_macros.svh"

    class SPRAM_reset_sequence extends uvm_sequence #(SPRAM_seq_item);
        `uvm_object_utils(SPRAM_reset_sequence)
        
        SPRAM_seq_item seq_item;

        function new(string name = "SPRAM_reset_sequence");
            super.new(name);
        endfunction

        task body;
            seq_item = SPRAM_seq_item::type_id::create("seq_item");
            start_item(seq_item);
            seq_item.rst_n = 0;
            finish_item(seq_item);
            seq_item.rst_n = 1;
        endtask : body
    endclass : SPRAM_reset_sequence

    class SPRAM_write_only_sequence extends uvm_sequence #(SPRAM_seq_item);
        `uvm_object_utils(SPRAM_write_only_sequence)
        
        localparam TESTS = 1000;

        SPRAM_seq_item seq_item;

        function new(string name = "SPRAM_write_only_sequence");
            super.new(name);
        endfunction

        task body;
            seq_item = SPRAM_seq_item::type_id::create("seq_item");

            seq_item.constraint_mode(0);
            seq_item.reset_cons.constraint_mode(1);
            seq_item.rx_valid_cons.constraint_mode(1);
            seq_item.write_only_follwed_write_cons.constraint_mode(1);

            repeat(TESTS) begin
                start_item(seq_item);
                assert (seq_item.randomize());
                finish_item(seq_item);
            end
        endtask : body
    endclass : SPRAM_write_only_sequence

    class SPRAM_read_only_sequence extends uvm_sequence #(SPRAM_seq_item);
        `uvm_object_utils(SPRAM_read_only_sequence)
        
        localparam TESTS = 1000;

        SPRAM_seq_item seq_item;

        function new(string name = "SPRAM_read_only_sequence");
            super.new(name);
        endfunction

        task body;
            seq_item = SPRAM_seq_item::type_id::create("seq_item");

            seq_item.constraint_mode(0);
            seq_item.reset_cons.constraint_mode(1);
            seq_item.rx_valid_cons.constraint_mode(1);
            seq_item.read_only_follwed_read_cons.constraint_mode(1);

            repeat(TESTS) begin
                start_item(seq_item);
                assert (seq_item.randomize());
                finish_item(seq_item);
            end
        endtask : body
    endclass : SPRAM_read_only_sequence

    class SPRAM_read_write_sequence extends uvm_sequence #(SPRAM_seq_item);
        `uvm_object_utils(SPRAM_read_write_sequence)
        
        localparam TESTS = 1000;

        SPRAM_seq_item seq_item;

        function new(string name = "SPRAM_read_write_sequence");
            super.new(name);
        endfunction

        task body;
            seq_item = SPRAM_seq_item::type_id::create("seq_item");

            seq_item.constraint_mode(0);
            seq_item.reset_cons.constraint_mode(1);
            seq_item.rx_valid_cons.constraint_mode(1);
            seq_item.read_write_cons.constraint_mode(1);

            repeat(TESTS) begin
                start_item(seq_item);
                assert (seq_item.randomize());
                finish_item(seq_item);
            end
        endtask : body
    endclass : SPRAM_read_write_sequence    
endpackage