package SPI_Slave_Agent_pkg;
    import uvm_pkg::*;
    `include "uvm_macros.svh"
    import SPI_Slave_sequencer_pkg::*;
    import SPI_Slave_drv_pkg::*;
    import SPI_Slave_monitor_pkg::*;
    import SPI_Slave_config_pkg::*;
    import SPI_Slave_seq_item_pkg::*;

    class SPI_Slave_Agent extends uvm_agent;
        `uvm_component_utils(SPI_Slave_Agent)

        SPI_Slave_sequencer sqr;
        SPI_Slave_driver drv;
        SPI_Slave_monitor mon;
        SPI_Slave_config cfg;
        uvm_analysis_port #(SPI_Slave_seq_item) agt_ap;

        function new(string name = "SPI_Slave_Agent", uvm_component parent = null);
            super.new(name, parent);
        endfunction

        function void build_phase(uvm_phase phase);
            super.build_phase(phase);
            if (!uvm_config_db #(SPI_Slave_config)::get(this, "", "SPI_SLAVE_CFG", cfg))
                `uvm_fatal("Build Phase", "Unable to retrieve the Configuration Object")

            if (cfg.is_active == UVM_ACTIVE) begin
                sqr = SPI_Slave_sequencer::type_id::create("sqr", this);
                drv = SPI_Slave_driver::type_id::create("drv", this);
            end
            mon = SPI_Slave_monitor::type_id::create("mon", this);
            agt_ap = new("agt_ap", this);
        endfunction : build_phase

        function void connect_phase(uvm_phase phase);
            super.connect_phase(phase);
            if (cfg.is_active == UVM_ACTIVE) begin
                drv.spi_slave_drv_vif = cfg.spi_slave_vif;
                drv.seq_item_port.connect(sqr.seq_item_export);
            end

            mon.spi_slave_mon_vif = cfg.spi_slave_vif;
            mon.mon_ap.connect(agt_ap);
        endfunction : connect_phase
    endclass : SPI_Slave_Agent
endpackage