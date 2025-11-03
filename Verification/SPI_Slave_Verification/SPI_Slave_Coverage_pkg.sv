package SPI_Slave_coverage_pkg;
    import uvm_pkg::*;
    `include "uvm_macros.svh"
    import shared_pkg::*;
    import SPI_Slave_seq_item_pkg::*;

    class SPI_Slave_coverage extends uvm_component;
        `uvm_component_utils(SPI_Slave_coverage)
        
        uvm_analysis_export #(SPI_Slave_seq_item) cov_export;
        uvm_tlm_analysis_fifo #(SPI_Slave_seq_item) cov_fifo;
        SPI_Slave_seq_item seq_item_cov;

        // CoverGroup
        covergroup CovGP;
            rx_data_cp: coverpoint seq_item_cov.rx_data[9:8] {
                bins Write_Add = {2'b00}; 
                bins Write_Data = {2'b01}; 
                bins Read_Add = {2'b10}; 
                bins Read_Data = {2'b11}; 
            }
            rx_data_trans_cp: coverpoint seq_item_cov.rx_data[9:8] {
                bins Write_Add_Write_Data = (2'b00 => 2'b01); 
                bins Read_Add_Read_Data = (2'b10 => 2'b11); 
            }
            SS_n_trans_cp: coverpoint seq_item_cov.SS_n {
                bins full_trans = (1 => 0[*13] => 1);
                bins extended_trans = (1 => 0[*23] => 1);
                bins SS_n_on = (1 => 0[*3]);
            }
            MOSI_trans_cp: coverpoint seq_item_cov.MOSI {
                bins Write_Add = (0 => 0 => 0);
                bins Write_Data = (0 => 0 => 1);
                bins Read_Add = (1 => 1 => 0);
                bins Read_Data = (1 => 1 => 1);
            }
            SS_n_MOSI_cross: cross SS_n_trans_cp, MOSI_trans_cp {
                option.cross_auto_bin_max = 0;
                bins MOSI_trans_with_SS_n_on = binsof(SS_n_trans_cp.SS_n_on) && binsof(MOSI_trans_cp);
            }
            SS_n_rx_data_cross: cross SS_n_trans_cp, rx_data_cp {
                option.cross_auto_bin_max = 0;
                bins Write_Add_on_SS_n = binsof(SS_n_trans_cp.full_trans) && binsof(rx_data_cp.Write_Add);
                bins Write_Data_on_SS_n = binsof(SS_n_trans_cp.full_trans) && binsof(rx_data_cp.Write_Data);
                bins Read_Add_on_SS_n = binsof(SS_n_trans_cp.full_trans) && binsof(rx_data_cp.Read_Add);
                bins Read_Data_on_SS_n = binsof(SS_n_trans_cp.extended_trans) && binsof(rx_data_cp.Read_Data);
            }
        endgroup

        function new(string name = "SPI_Slave_coverage", uvm_component parent = null);
            super.new(name, parent);
            CovGP = new;
        endfunction

        function void build_phase(uvm_phase phase);
            super.build_phase(phase);
            cov_export = new("cov_export", this);
            cov_fifo = new("cov_fifo", this);
        endfunction : build_phase

        function void connect_phase(uvm_phase phase);
            super.connect_phase(phase);
            cov_export.connect(cov_fifo.analysis_export);
        endfunction : connect_phase

        task run_phase(uvm_phase phase);
            super.run_phase(phase);
            forever begin
                cov_fifo.get(seq_item_cov);
                CovGP.sample();
            end
        endtask : run_phase

    endclass : SPI_Slave_coverage
endpackage