package SPI_Slave_config_pkg;
    import uvm_pkg::*;
    `include "uvm_macros.svh"

    class SPI_Slave_config extends uvm_object;
        `uvm_object_utils(SPI_Slave_config)

        virtual SPI_Slave_if spi_slave_vif;
        uvm_active_passive_enum is_active;

        function new(string name = "SPI_Slave_config");
            super.new(name);
        endfunction
    endclass : SPI_Slave_config
endpackage