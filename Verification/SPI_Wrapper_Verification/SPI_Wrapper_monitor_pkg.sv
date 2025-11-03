package SPI_Wrapper_monitor_pkg;
    import uvm_pkg::*;
    `include "uvm_macros.svh"
    import SPI_Wrapper_seq_item_pkg::*;

    class SPI_Wrapper_monitor extends uvm_monitor;
        `uvm_component_utils(SPI_Wrapper_monitor)

        virtual SPI_Wrapper_if mon_vif;
        SPI_Wrapper_seq_item seq_item_mon;
        uvm_analysis_port #(SPI_Wrapper_seq_item) mon_ap;

        function new(string name = "SPI_Wrapper_monitor", uvm_component parent = null);
            super.new(name, parent);
        endfunction

        function void build_phase(uvm_phase phase);
            super.build_phase(phase);
            mon_ap = new("mon_ap", this);
        endfunction : build_phase

        task run_phase(uvm_phase phase);
            super.run_phase(phase);

            forever begin
                seq_item_mon = SPI_Wrapper_seq_item::type_id::create("seq_item_mon");

                @(negedge mon_vif.clk);

                seq_item_mon.rst_n = mon_vif.rst_n;
                seq_item_mon.SS_n = mon_vif.SS_n;
                seq_item_mon.MOSI = mon_vif.MOSI;
                seq_item_mon.MISO = mon_vif.MISO;

                seq_item_mon.MISO_ref = mon_vif.MISO_ref;

                mon_ap.write(seq_item_mon);
                `uvm_info("run_phase_mon", seq_item_mon.convert2string(), UVM_HIGH)
            end

        endtask : run_phase

    endclass : SPI_Wrapper_monitor
endpackage