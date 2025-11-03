package SPRAM_coverage_pkg;
    import shared_pkg::*;
    import uvm_pkg::*;
    `include "uvm_macros.svh"
    import SPRAM_seq_item_pkg::*;

    class SPRAM_coverage extends uvm_component;
        `uvm_component_utils(SPRAM_coverage)
        
        localparam ADDR_SIZE = shared_pkg::ADDR_SIZE;
        localparam WR_ADD = shared_pkg::WR_ADD;
        localparam WR_DAT = shared_pkg::WR_DAT;
        localparam RD_ADD = shared_pkg::RD_ADD;
        localparam RD_DAT = shared_pkg::RD_DAT;

        uvm_analysis_export #(SPRAM_seq_item) cov_export;
        uvm_tlm_analysis_fifo #(SPRAM_seq_item) cov_fifo;
        SPRAM_seq_item seq_item_cov;

        // CoverGroup
        covergroup CovGP;
            din_cp: coverpoint seq_item_cov.din[ADDR_SIZE+1:ADDR_SIZE] {
                bins Write_Add = {WR_ADD}; 
                bins Write_Dat = {WR_DAT}; 
                bins Read_Add = {RD_ADD}; 
                bins Read_Dat = {RD_DAT};
                bins Write_Add_Dat = (WR_ADD => WR_DAT);
                bins Read_Add_Dat = (RD_ADD => RD_DAT);
                ignore_bins check_seq = (WR_ADD => WR_DAT => RD_ADD => RD_DAT); 
            }
            tx_valid_cp: coverpoint seq_item_cov.tx_valid {
                bins active = {1'b1}; 
                bins not_active = {1'b0}; 
            }
            rx_valid_cp: coverpoint seq_item_cov.rx_valid {
                bins active = {1'b1}; 
                bins not_active = {1'b0}; 
            }

            din_rx_valid_cross: cross din_cp, rx_valid_cp {
                option.cross_auto_bin_max = 0;
                bins write_add_rx_active = binsof(din_cp.Write_Add) && binsof(rx_valid_cp.active);
                bins write_data_rx_active = binsof(din_cp.Write_Dat) && binsof(rx_valid_cp.active);
                bins read_add_rx_active = binsof(din_cp.Read_Add) && binsof(rx_valid_cp.active);
                bins read_data_rx_active = binsof(din_cp.Read_Dat) && binsof(rx_valid_cp.active);
            }
            din_tx_valid_cross: cross din_cp, tx_valid_cp {
                option.cross_auto_bin_max = 0;
                bins read_data_tx_active = binsof(din_cp.Read_Dat) && binsof(tx_valid_cp.active);
            }
        endgroup    

        function new(string name = "SPRAM_coverage", uvm_component parent = null);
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
        endfunction

        task run_phase(uvm_phase phase);
            super.run_phase(phase);
            forever begin
                cov_fifo.get(seq_item_cov);
                CovGP.sample();
            end
        endtask : run_phase

    endclass : SPRAM_coverage
endpackage