package SPRAM_test_pkg;
    import uvm_pkg::*;
    `include "uvm_macros.svh"
    import SPRAM_env_pkg::*;
    import SPRAM_config_pkg::*;
    import SPRAM_sequence_pkg::*;

    class SPRAM_test extends uvm_test;
        `uvm_component_utils(SPRAM_test)

        SPRAM_env env;
        SPRAM_config cfg;
        SPRAM_reset_sequence reset_seq;
        SPRAM_write_only_sequence write_only_seq;
        SPRAM_read_only_sequence read_only_seq;
        SPRAM_read_write_sequence read_write_seq;
        virtual SPRAM_if vif;

        function new(string name = "SPRAM_test", uvm_component parent = null);
            super.new(name, parent);
        endfunction 

        function void build_phase(uvm_phase phase);
            super.build_phase(phase);
            
            env = SPRAM_env::type_id::create("env", this);
            cfg = SPRAM_config::type_id::create("cfg");
            reset_seq = SPRAM_reset_sequence::type_id::create("reset_seq");
            write_only_seq = SPRAM_write_only_sequence::type_id::create("write_only_seq");
            read_only_seq = SPRAM_read_only_sequence::type_id::create("read_only_seq");
            read_write_seq = SPRAM_read_write_sequence::type_id::create("read_write_seq");

            if (!uvm_config_db #(virtual SPRAM_if)::get(this, "", "SPRAM_if", cfg.vif))
                `uvm_fatal("Build Phase", "Unable to retrieve the virtual Interface")
            
            cfg.is_active = UVM_ACTIVE;

            uvm_config_db #(SPRAM_config)::set(this, "*", "SPRAM_CFG", cfg);
        endfunction : build_phase

        task run_phase(uvm_phase phase);
            super.run_phase(phase);
            phase.raise_objection(this);

            `uvm_info("run_phase", "Reset Asserted", UVM_LOW)
            reset_seq.start(env.agt.sqr);       
            `uvm_info("run_phase", "Reset Deasserted", UVM_LOW)

            `uvm_info("run_phase", "Write Only Started", UVM_LOW)
            write_only_seq.start(env.agt.sqr);         
            `uvm_info("run_phase", "Write only Finished", UVM_LOW)

            `uvm_info("run_phase", "Read Only Started", UVM_LOW)
            read_only_seq.start(env.agt.sqr);         
            `uvm_info("run_phase", "Read only Finished", UVM_LOW)

            `uvm_info("run_phase", "Read Write Started", UVM_LOW)
            read_write_seq.start(env.agt.sqr);         
            `uvm_info("run_phase", "Read Write Finished", UVM_LOW)

            phase.drop_objection(this);
        endtask : run_phase

    endclass : SPRAM_test
endpackage