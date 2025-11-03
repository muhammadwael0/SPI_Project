package SPI_Slave_drv_pkg;
    import uvm_pkg::*;
    `include "uvm_macros.svh"
    import SPI_Slave_seq_item_pkg::*;

    class SPI_Slave_driver extends uvm_driver #(SPI_Slave_seq_item);
        `uvm_component_utils(SPI_Slave_driver)

        virtual SPI_Slave_if spi_slave_drv_vif;
        SPI_Slave_seq_item seq_item_stim;

        function new(string name = "SPI_Slave_driver", uvm_component parent = null);
            super.new(name, parent);
        endfunction

        task run_phase(uvm_phase phase);
            super.run_phase(phase);

            forever begin
                seq_item_stim = SPI_Slave_seq_item::type_id::create("SPI_Slave_seq_item_Stimulus");
                seq_item_port.get_next_item(seq_item_stim);
                
                spi_slave_drv_vif.rst_n = seq_item_stim.rst_n;
                spi_slave_drv_vif.SS_n = seq_item_stim.SS_n; 
                spi_slave_drv_vif.MOSI = seq_item_stim.MOSI;
                spi_slave_drv_vif.tx_valid = seq_item_stim.tx_valid;
                spi_slave_drv_vif.tx_data = seq_item_stim.tx_data;

                @(negedge spi_slave_drv_vif.clk);

                seq_item_port.item_done();
                `uvm_info("run_phase", seq_item_stim.convert2string_stimulus(), UVM_HIGH)
            end

        endtask : run_phase

    endclass : SPI_Slave_driver
endpackage