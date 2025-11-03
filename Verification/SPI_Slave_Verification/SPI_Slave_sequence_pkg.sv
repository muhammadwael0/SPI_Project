package SPI_Slave_sequence_pkg;
    import uvm_pkg::*;
    import SPI_Slave_seq_item_pkg::*;
    `include "uvm_macros.svh"

    class SPI_Slave_main_sequence extends uvm_sequence #(SPI_Slave_seq_item);
        `uvm_object_utils(SPI_Slave_main_sequence)
        
        localparam TESTS = 1000;

        SPI_Slave_seq_item seq_item;

        function new(string name = "SPI_Slave_main_sequence");
            super.new(name);
        endfunction

        task body;
            seq_item = SPI_Slave_seq_item::type_id::create("seq_item");

            repeat(TESTS) begin
                start_item(seq_item);
                assert (seq_item.randomize());
                finish_item(seq_item);
            end
        endtask : body
    endclass : SPI_Slave_main_sequence

    class SPI_Slave_reset_sequence extends uvm_sequence #(SPI_Slave_seq_item);
        `uvm_object_utils(SPI_Slave_reset_sequence)
        
        SPI_Slave_seq_item seq_item;

        function new(string name = "SPI_Slave_reset_sequence");
            super.new(name);
        endfunction

        task body;
            seq_item = SPI_Slave_seq_item::type_id::create("seq_item");

            start_item(seq_item);
            seq_item.rst_n = 0;
            finish_item(seq_item);

            start_item(seq_item);
            seq_item.rst_n = 1;
            finish_item(seq_item);

        endtask : body
    endclass : SPI_Slave_reset_sequence
    
endpackage