package SPRAM_env_pkg;
    import uvm_pkg::*;
    `include "uvm_macros.svh"
    import SPRAM_Agent_pkg::*;
    import SPRAM_scoreboard_pkg::*;
    import SPRAM_coverage_pkg::*;

    class SPRAM_env extends uvm_env;
        `uvm_component_utils(SPRAM_env)

        SPRAM_Agent agt;
        SPRAM_scoreboard sb;
        SPRAM_coverage cov;

        function new(string name = "SPRAM_env", uvm_component parent = null);
            super.new(name, parent);
        endfunction

        function void build_phase(uvm_phase phase);
            super.build_phase(phase);
            agt = SPRAM_Agent::type_id::create("agt", this);
            sb = SPRAM_scoreboard::type_id::create("sb", this);
            cov = SPRAM_coverage::type_id::create("cov", this);
        endfunction : build_phase

        function void connect_phase(uvm_phase phase);
            super.connect_phase(phase);
            agt.agt_ap.connect(sb.sb_export);
            agt.agt_ap.connect(cov.cov_export);
        endfunction : connect_phase
    endclass : SPRAM_env
endpackage