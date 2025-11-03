package SPRAM_sequencer_pkg;
    import uvm_pkg::*;
    import SPRAM_seq_item_pkg::*;
    `include "uvm_macros.svh"

    class SPRAM_sequencer extends uvm_sequencer #(SPRAM_seq_item);
        `uvm_component_utils(SPRAM_sequencer)

        function new(string name = "SPRAM_sequencer", uvm_component parent = null);
            super.new(name, parent);
        endfunction
    endclass : SPRAM_sequencer

endpackage