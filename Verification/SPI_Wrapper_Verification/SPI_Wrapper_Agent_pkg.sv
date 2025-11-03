package SPI_Wrapper_Agent_pkg;
    import uvm_pkg::*;
    `include "uvm_macros.svh"
    import SPI_Wrapper_sequencer_pkg::*;
    import SPI_Wrapper_drv_pkg::*;
    import SPI_Wrapper_monitor_pkg::*;
    import SPI_Wrapper_config_pkg::*;
    import SPI_Wrapper_seq_item_pkg::*;

    class SPI_Wrapper_Agent extends uvm_agent;
        `uvm_component_utils(SPI_Wrapper_Agent)

        SPI_Wrapper_sequencer sqr;
        SPI_Wrapper_driver drv;
        SPI_Wrapper_monitor mon;
        SPI_Wrapper_config cfg;
        uvm_analysis_port #(SPI_Wrapper_seq_item) agt_ap;

        function new(string name = "SPI_Wrapper_Agent", uvm_component parent = null);
            super.new(name, parent);
        endfunction

        function void build_phase(uvm_phase phase);
            super.build_phase(phase);
            if (!uvm_config_db #(SPI_Wrapper_config)::get(this, "", "SPI_Wrapper_CFG", cfg))
                `uvm_fatal("Build Phase", "Unable to retrieve the Configuration Object")
                
            if (cfg.is_active == UVM_ACTIVE) begin
                sqr = SPI_Wrapper_sequencer::type_id::create("sqr", this);
                drv = SPI_Wrapper_driver::type_id::create("drv", this);
            end
            mon = SPI_Wrapper_monitor::type_id::create("mon", this);
            agt_ap = new("agt_ap", this);

        endfunction : build_phase

        function void connect_phase(uvm_phase phase);
            super.connect_phase(phase);
            if (cfg.is_active == UVM_ACTIVE) begin
                drv.drv_vif = cfg.vif;
                drv.seq_item_port.connect(sqr.seq_item_export);
            end
                
            mon.mon_vif = cfg.vif;
            mon.mon_ap.connect(agt_ap);
        endfunction : connect_phase
    endclass : SPI_Wrapper_Agent
endpackage