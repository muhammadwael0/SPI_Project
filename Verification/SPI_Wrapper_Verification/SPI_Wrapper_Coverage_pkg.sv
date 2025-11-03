package SPI_Wrapper_coverage_pkg;
    import shared_pkg::*;
    import uvm_pkg::*;
    `include "uvm_macros.svh"
    import SPI_Wrapper_seq_item_pkg::*;

    class SPI_Wrapper_coverage extends uvm_component;
        `uvm_component_utils(SPI_Wrapper_coverage)
        
        localparam ADDR_SIZE = shared_pkg::ADDR_SIZE;
        localparam WR_ADD = shared_pkg::WR_ADD;
        localparam WR_DAT = shared_pkg::WR_DAT;
        localparam RD_ADD = shared_pkg::RD_ADD;
        localparam RD_DAT = shared_pkg::RD_DAT;

        uvm_analysis_export #(SPI_Wrapper_seq_item) cov_export;
        uvm_tlm_analysis_fifo #(SPI_Wrapper_seq_item) cov_fifo;
        SPI_Wrapper_seq_item seq_item_cov;

        // CoverGroup
        covergroup CovGP;
            // no coverage
        endgroup    

        function new(string name = "SPI_Wrapper_coverage", uvm_component parent = null);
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

    endclass : SPI_Wrapper_coverage
endpackage