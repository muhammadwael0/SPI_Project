package SPI_Slave_test_pkg;
    import uvm_pkg::*;
    `include "uvm_macros.svh"
    import SPI_Slave_env_pkg::*;
    import SPI_Slave_config_pkg::*;
    import SPI_Slave_sequence_pkg::*;

    class SPI_Slave_test extends uvm_test;
        `uvm_component_utils(SPI_Slave_test)

        SPI_Slave_env env;
        SPI_Slave_config cfg;
        SPI_Slave_main_sequence main_seq;
        SPI_Slave_reset_sequence reset_seq;
        virtual SPI_Slave_if spi_slave_vif;

        function new(string name = "SPI_Slave_test", uvm_component parent = null);
            super.new(name, parent);
        endfunction 

        function void build_phase(uvm_phase phase);
            super.build_phase(phase);
            env = SPI_Slave_env::type_id::create("env", this);
            cfg = SPI_Slave_config::type_id::create("cfg");
            main_seq = SPI_Slave_main_sequence::type_id::create("main_seq");
            reset_seq = SPI_Slave_reset_sequence::type_id::create("reset_seq");

            if (!uvm_config_db #(virtual SPI_Slave_if)::get(this, "", "SPI_Slave_if", cfg.spi_slave_vif))
                `uvm_fatal("Build Phase", "Unable to retrieve the virtual Interface")
             
            cfg.is_active = UVM_ACTIVE;

            uvm_config_db #(SPI_Slave_config)::set(this, "*", "SPI_Slave_CFG", cfg);
        endfunction : build_phase

        task run_phase(uvm_phase phase);
            super.run_phase(phase);
            phase.raise_objection(this);

            `uvm_info("run_phase", "Reset Asserted", UVM_LOW)
            reset_seq.start(env.agt.sqr);       
            `uvm_info("run_phase", "Reset Deasserted", UVM_LOW)

            `uvm_info("run_phase", "Stimulus Generation Started", UVM_LOW)
            main_seq.start(env.agt.sqr);         
            `uvm_info("run_phase", "Stimulus Generation Finished", UVM_LOW)

            phase.drop_objection(this);
        endtask : run_phase

    endclass : SPI_Slave_test
endpackage