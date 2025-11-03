package SPRAM_drv_pkg;
    import uvm_pkg::*;
    `include "uvm_macros.svh"
    import SPRAM_seq_item_pkg::*;

    class SPRAM_driver extends uvm_driver #(SPRAM_seq_item);
        `uvm_component_utils(SPRAM_driver)

        virtual SPRAM_if drv_vif;
        SPRAM_seq_item seq_item_stim;

        function new(string name = "SPRAM_driver", uvm_component parent = null);
            super.new(name, parent);
        endfunction

        task run_phase(uvm_phase phase);
            super.run_phase(phase);

            forever begin
                seq_item_stim = SPRAM_seq_item::type_id::create("seq_item_Stimulus");
                seq_item_port.get_next_item(seq_item_stim);
                
                @(negedge drv_vif.clk);

                drv_vif.rst_n = seq_item_stim.rst_n;
                drv_vif.rx_valid = seq_item_stim.rx_valid; 
                drv_vif.din = seq_item_stim.din;

                seq_item_port.item_done();
                `uvm_info("run_phase", seq_item_stim.convert2string_stimulus(), UVM_HIGH)
            end
        endtask : run_phase

    endclass : SPRAM_driver
endpackage