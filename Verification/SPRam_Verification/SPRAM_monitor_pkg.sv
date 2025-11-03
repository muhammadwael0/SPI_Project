package SPRAM_monitor_pkg;
    import uvm_pkg::*;
    `include "uvm_macros.svh"
    import SPRAM_seq_item_pkg::*;

    class SPRAM_monitor extends uvm_monitor;
        `uvm_component_utils(SPRAM_monitor)

        virtual SPRAM_if mon_vif;
        SPRAM_seq_item seq_item_mon;
        uvm_analysis_port #(SPRAM_seq_item) mon_ap;

        function new(string name = "SPRAM_monitor", uvm_component parent = null);
            super.new(name, parent);
        endfunction

        function void build_phase(uvm_phase phase);
            super.build_phase(phase);
            mon_ap = new("mon_ap", this);
        endfunction : build_phase

        task run_phase(uvm_phase phase);
            super.run_phase(phase);

            forever begin
                seq_item_mon = SPRAM_seq_item::type_id::create("seq_item_mon");

                @(negedge mon_vif.clk);

                seq_item_mon.rst_n = mon_vif.rst_n;
                seq_item_mon.din = mon_vif.din;
                seq_item_mon.rx_valid = mon_vif.rx_valid;
                seq_item_mon.dout = mon_vif.dout;
                seq_item_mon.tx_valid = mon_vif.tx_valid;

                seq_item_mon.tx_valid_ref = mon_vif.tx_valid_ref;
                seq_item_mon.dout_ref = mon_vif.dout_ref;

                mon_ap.write(seq_item_mon);
                `uvm_info("run_phase_mon", seq_item_mon.convert2string(), UVM_HIGH)
            end

        endtask : run_phase

    endclass : SPRAM_monitor
endpackage