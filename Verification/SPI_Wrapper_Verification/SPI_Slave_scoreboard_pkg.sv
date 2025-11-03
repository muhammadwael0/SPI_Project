package SPI_Slave_scoreboard_pkg;
    import uvm_pkg::*;
    `include "uvm_macros.svh"
    import shared_pkg::*;
    import SPI_Slave_seq_item_pkg::*;

    class SPI_Slave_scoreboard extends uvm_scoreboard;
        `uvm_component_utils(SPI_Slave_scoreboard)

        uvm_analysis_export #(SPI_Slave_seq_item) sb_export;
        uvm_tlm_analysis_fifo #(SPI_Slave_seq_item) sb_fifo;
        SPI_Slave_seq_item seq_item_sb;

        integer error_count = 0, correct_count = 0;

        function new(string name = "SPI_Slave_scoreboard", uvm_component parent = null);
            super.new(name, parent);
        endfunction

        function void build_phase(uvm_phase phase);
            super.build_phase(phase);
            sb_export = new("sb_export", this);
            sb_fifo = new("sb_fifo", this);
        endfunction : build_phase

        function void connect_phase(uvm_phase phase);
            super.connect_phase(phase);
            sb_export.connect(sb_fifo.analysis_export);
        endfunction : connect_phase

        task run_phase(uvm_phase phase);
            super.run_phase(phase);
            forever begin
                sb_fifo.get(seq_item_sb);
                if (seq_item_sb.MISO === seq_item_sb.MISO_ref && seq_item_sb.rx_data === seq_item_sb.rx_data_ref && seq_item_sb.rx_valid == seq_item_sb.rx_valid_ref) begin
                    correct_count++;
                    `uvm_info("run_phase", $sformatf("Correct Output: %s", seq_item_sb.convert2string()), UVM_HIGH)
                end
                else begin
                    error_count++;
                    `uvm_error("run_phase", $sformatf("Mismatch:\nDUT MISO = 0b%b\nExpected = 0b%b\nDUT rx_valid = 0b%b\nExpected = 0b%b\n
                    DUT rx_data = 0h%h\nExpected = 0h%h\nItem = %s", seq_item_sb.MISO, seq_item_sb.MISO_ref, seq_item_sb.rx_valid, seq_item_sb.rx_valid_ref, 
                    seq_item_sb.rx_data, seq_item_sb.rx_data_ref, seq_item_sb.convert2string()));                
                end
            end
        endtask : run_phase

        function void report_phase(uvm_phase phase);
            super.report_phase(phase);
            `uvm_info("report_phase", $sformatf("Total Successful transactions = %0d", correct_count), UVM_MEDIUM);
            `uvm_info("report_phase", $sformatf("Total Failed transactions = %0d", error_count), UVM_MEDIUM);
        endfunction : report_phase

    endclass : SPI_Slave_scoreboard
endpackage