package SPI_Wrapper_test_pkg;
    import uvm_pkg::*;
    `include "uvm_macros.svh"
    import SPI_Wrapper_env_pkg::*;
    import SPI_Wrapper_config_pkg::*;
    import SPI_Slave_env_pkg::*;
    import SPI_Slave_config_pkg::*;
    import SPRAM_env_pkg::*;
    import SPRAM_config_pkg::*;
    import SPI_Wrapper_sequence_pkg::*;

    class SPI_Wrapper_test extends uvm_test;
        `uvm_component_utils(SPI_Wrapper_test)

        SPI_Wrapper_env wrapper_env;
        SPI_Wrapper_config wrapper_cfg;

        SPI_Slave_env slave_env;
        SPI_Slave_config slave_cfg;

        SPRAM_env spram_env;
        SPRAM_config spram_cfg;

        SPI_Wrapper_reset_sequence reset_seq;
        SPI_Wrapper_write_only_sequence write_only_seq;
        SPI_Wrapper_read_only_sequence read_only_seq;
        SPI_Wrapper_read_write_sequence read_write_seq;
        virtual SPI_Wrapper_if vif;

        function new(string name = "SPI_Wrapper_test", uvm_component parent = null);
            super.new(name, parent);
        endfunction 

        function void build_phase(uvm_phase phase);
            super.build_phase(phase);
            
            wrapper_env = SPI_Wrapper_env::type_id::create("wrapper_env", this);
            wrapper_cfg = SPI_Wrapper_config::type_id::create("wrapper_cfg");

            slave_env = SPI_Slave_env::type_id::create("slave_env", this);
            slave_cfg = SPI_Slave_config::type_id::create("slave_cfg");

            spram_env = SPRAM_env::type_id::create("spram_env", this);
            spram_cfg = SPRAM_config::type_id::create("spram_cfg");

            reset_seq = SPI_Wrapper_reset_sequence::type_id::create("reset_seq");
            write_only_seq = SPI_Wrapper_write_only_sequence::type_id::create("write_only_seq");
            read_only_seq = SPI_Wrapper_read_only_sequence::type_id::create("read_only_seq");
            read_write_seq = SPI_Wrapper_read_write_sequence::type_id::create("read_write_seq");

            if (!uvm_config_db #(virtual SPI_Wrapper_if)::get(this, "", "SPI_Wrapper_if", wrapper_cfg.vif))
                `uvm_fatal("Build Phase", "Unable to retrieve the virtual Interface of SPI_Wrapper_if")

            if (!uvm_config_db #(virtual SPI_Slave_if)::get(this, "", "SPI_Slave_if", slave_cfg.spi_slave_vif))
                `uvm_fatal("Build Phase", "Unable to retrieve the virtual Interface of SPI_Slave_if")

            if (!uvm_config_db #(virtual SPRAM_if)::get(this, "", "SPRAM_if", spram_cfg.vif))
                `uvm_fatal("Build Phase", "Unable to retrieve the virtual Interface of SPRAM_if")
            
            slave_cfg.is_active = UVM_PASSIVE;
            spram_cfg.is_active = UVM_PASSIVE;  
            wrapper_cfg.is_active = UVM_ACTIVE;

            uvm_config_db #(SPI_Wrapper_config)::set(this, "*", "SPI_Wrapper_CFG", wrapper_cfg);
            uvm_config_db #(SPI_Slave_config)::set(this, "*", "SPI_SLAVE_CFG", slave_cfg);
            uvm_config_db #(SPRAM_config)::set(this, "*", "SPRAM_CFG", spram_cfg);
        endfunction : build_phase

        task run_phase(uvm_phase phase);
            super.run_phase(phase);
            phase.raise_objection(this);

            `uvm_info("run_phase", "Reset Asserted", UVM_LOW)
            reset_seq.start(wrapper_env.agt.sqr);       
            `uvm_info("run_phase", "Reset Deasserted", UVM_LOW)

            `uvm_info("run_phase", "Write Only Started", UVM_LOW)
            write_only_seq.start(wrapper_env.agt.sqr);         
            `uvm_info("run_phase", "Write only Finished", UVM_LOW)

            `uvm_info("run_phase", "Read Only Started", UVM_LOW)
            read_only_seq.start(wrapper_env.agt.sqr);         
            `uvm_info("run_phase", "Read only Finished", UVM_LOW)

            `uvm_info("run_phase", "Read Write Started", UVM_LOW)
            read_write_seq.start(wrapper_env.agt.sqr);         
            `uvm_info("run_phase", "Read Write Finished", UVM_LOW)

            phase.drop_objection(this);
        endtask : run_phase

    endclass : SPI_Wrapper_test
endpackage