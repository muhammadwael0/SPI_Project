package SPI_Slave_monitor_pkg;
    import uvm_pkg::*;
    `include "uvm_macros.svh"
    import SPI_Slave_seq_item_pkg::*;

    class SPI_Slave_monitor extends uvm_monitor;
        `uvm_component_utils(SPI_Slave_monitor)

        virtual SPI_Slave_if spi_slave_mon_vif;
        SPI_Slave_seq_item seq_item_mon;
        uvm_analysis_port #(SPI_Slave_seq_item) mon_ap;

        function new(string name = "SPI_Slave_monitor", uvm_component parent = null);
            super.new(name, parent);
        endfunction

        function void build_phase(uvm_phase phase);
            super.build_phase(phase);
            mon_ap = new("mon_ap", this);
        endfunction : build_phase

        task run_phase(uvm_phase phase);
            super.run_phase(phase);

            forever begin
                seq_item_mon = SPI_Slave_seq_item::type_id::create("seq_item_mon");

                @(negedge spi_slave_mon_vif.clk);

                seq_item_mon.rst_n = spi_slave_mon_vif.rst_n;
                seq_item_mon.SS_n = spi_slave_mon_vif.SS_n;
                seq_item_mon.MOSI = spi_slave_mon_vif.MOSI;
                seq_item_mon.tx_valid = spi_slave_mon_vif.tx_valid;
                seq_item_mon.tx_data = spi_slave_mon_vif.tx_data;
                seq_item_mon.rx_valid = spi_slave_mon_vif.rx_valid;
                seq_item_mon.rx_data = spi_slave_mon_vif.rx_data;
                seq_item_mon.MISO = spi_slave_mon_vif.MISO;

                seq_item_mon.rx_data_ref = spi_slave_mon_vif.rx_data_ref;
                seq_item_mon.rx_valid_ref = spi_slave_mon_vif.rx_valid_ref;
                seq_item_mon.MISO_ref = spi_slave_mon_vif.MISO_ref;

                mon_ap.write(seq_item_mon);
                `uvm_info("run_phase_mon", seq_item_mon.convert2string(), UVM_HIGH)
            end

        endtask : run_phase

    endclass : SPI_Slave_monitor
endpackage