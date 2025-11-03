import uvm_pkg::*;
import SPI_Wrapper_test_pkg::*;
`include "uvm_macros.svh"
import shared_pkg::*;

module top();
    bit clk;
    
    initial begin
        forever #5 clk = ~clk;
    end

    // instantiate the interface
    SPI_Wrapper_if spi_wrapper_if (clk);
    SPI_Slave_if spi_slave_if (clk);
    SPRAM_if spram_if (clk);
    
    // instantiate the DUT
    WRAPPER dut (spi_wrapper_if);

    assign spi_slave_if.MOSI = spi_wrapper_if.MOSI;
    assign spi_slave_if.rst_n = spi_wrapper_if.rst_n;
    assign spi_slave_if.SS_n = spi_wrapper_if.SS_n;
    assign spi_slave_if.tx_valid = dut.tx_valid;
    assign spi_slave_if.tx_data = dut.tx_data_dout;
    assign spi_slave_if.rx_data = dut.rx_data_din;
    assign spi_slave_if.rx_valid = dut.rx_valid;
    assign spi_slave_if.MISO = spi_wrapper_if.MISO;

    assign spi_slave_if.MISO_ref = spi_wrapper_if.MISO_ref;
    assign spi_slave_if.rx_data_ref = gold_model.rx_data;
    assign spi_slave_if.rx_valid_ref = gold_model.rx_valid;

    assign spram_if.din = dut.rx_data_din;
    assign spram_if.rst_n = spi_wrapper_if.rst_n;
    assign spram_if.rx_valid = dut.rx_valid;
    assign spram_if.dout = dut.tx_data_dout;
    assign spram_if.tx_valid = dut.tx_valid;

    assign spram_if.dout_ref = gold_model.tx_data;
    assign spram_if.tx_valid_ref = gold_model.tx_valid;


    // instantiate the Gold Model
    SPI_Wrapper_GM gold_model (
        .clk(clk), 
        .rst_n(spi_wrapper_if.rst_n),
        .SS_n(spi_wrapper_if.SS_n),
        .MOSI(spi_wrapper_if.MOSI),
        .MISO(spi_wrapper_if.MISO_ref)
    );

    bind WRAPPER SPI_Wrapper_SVA wrapper_SVA_inst (spi_wrapper_if);

    initial begin
        uvm_config_db #(virtual SPI_Wrapper_if)::set(null, "uvm_test_top", "SPI_Wrapper_if", spi_wrapper_if);
        uvm_config_db #(virtual SPI_Slave_if)::set(null, "uvm_test_top", "SPI_Slave_if", spi_slave_if);
        uvm_config_db #(virtual SPRAM_if)::set(null, "uvm_test_top", "SPRAM_if", spram_if);
        run_test("SPI_Wrapper_test");
    end
endmodule

