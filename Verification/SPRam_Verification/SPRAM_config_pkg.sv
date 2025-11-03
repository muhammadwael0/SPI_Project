package SPRAM_config_pkg;
    import uvm_pkg::*;
    `include "uvm_macros.svh"

    class SPRAM_config extends uvm_object;
        `uvm_object_utils(SPRAM_config)

        virtual SPRAM_if vif;
        uvm_active_passive_enum is_active;

        function new(string name = "SPRAM_config");
            super.new(name);
        endfunction
    endclass : SPRAM_config
endpackage