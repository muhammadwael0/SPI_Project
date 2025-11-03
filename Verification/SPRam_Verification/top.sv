import uvm_pkg::*;
import SPRAM_test_pkg::*;
`include "uvm_macros.svh"
import shared_pkg::*;

module top();
    bit clk;
    
    initial begin
        forever #5 clk = ~clk;
    end

    // instantiate the interface
    SPRAM_if #(.MEM_DEPTH(shared_pkg::MEM_DEPTH), .ADDR_SIZE(shared_pkg::ADDR_SIZE)) spram_if (clk);

    // instantiate the DUT
    RAM dut (spram_if);

    SPRAM_GM #(
        .MEM_DEPTH(spram_if.MEM_DEPTH),
        .ADDR_SIZE(spram_if.ADDR_SIZE)
    ) gold_model (
        .clk(clk), 
        .rst_n(spram_if.rst_n),
        .D_in(spram_if.din),
        .rx_valid(spram_if.rx_valid),
        .D_out(spram_if.dout_ref),
        .tx_valid(spram_if.tx_valid_ref)
    );

    bind RAM SPRAM_SVA SPRAM_SVA_inst (spram_if);

    initial begin
        uvm_config_db #(virtual SPRAM_if)::set(null, "uvm_test_top", "SPRAM_if", spram_if);
        run_test("SPRAM_test");
    end
endmodule