package SPRAM_Agent_pkg;
    import uvm_pkg::*;
    `include "uvm_macros.svh"
    import SPRAM_sequencer_pkg::*;
    import SPRAM_drv_pkg::*;
    import SPRAM_monitor_pkg::*;
    import SPRAM_config_pkg::*;
    import SPRAM_seq_item_pkg::*;

    class SPRAM_Agent extends uvm_agent;
        `uvm_component_utils(SPRAM_Agent)

        SPRAM_sequencer sqr;
        SPRAM_driver drv;
        SPRAM_monitor mon;
        SPRAM_config cfg;
        uvm_analysis_port #(SPRAM_seq_item) agt_ap;

        function new(string name = "SPRAM_Agent", uvm_component parent = null);
            super.new(name, parent);
        endfunction

        function void build_phase(uvm_phase phase);
            super.build_phase(phase);
            if (!uvm_config_db #(SPRAM_config)::get(this, "", "SPRAM_CFG", cfg))
                `uvm_fatal("Build Phase", "Unable to retrieve the Configuration Object")
                
            if (cfg.is_active == UVM_ACTIVE) begin
                sqr = SPRAM_sequencer::type_id::create("sqr", this);
                drv = SPRAM_driver::type_id::create("drv", this);
            end
            mon = SPRAM_monitor::type_id::create("mon", this);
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
    endclass : SPRAM_Agent
endpackage