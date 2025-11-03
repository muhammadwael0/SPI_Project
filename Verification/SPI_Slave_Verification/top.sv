import uvm_pkg::*;
import SPI_Slave_test_pkg::*;
`include "uvm_macros.svh"

module top();
    bit clk;
    
    initial begin
        forever #5 clk = ~clk;
    end

    // instantiate the interface
    SPI_Slave_if spi_slave_if (clk);

    // instantiate the DUT
    SLAVE dut (spi_slave_if);

    SPI_Slave_GM #(
        .IDLE(shared_pkg::IDLE),
        .CHK_CMD(shared_pkg::CHK_CMD),
        .WRITE(shared_pkg::WRITE),
        .READ_ADD(shared_pkg::READ_ADD),
        .READ_DATA(shared_pkg::READ_DATA)
    ) gold_model (
        .clk(clk), 
        .rst_n(spi_slave_if.rst_n),
        .SS_n(spi_slave_if.SS_n),
        .tx_data(spi_slave_if.tx_data),
        .tx_valid(spi_slave_if.tx_valid),
        .MOSI(spi_slave_if.MOSI),
        .MISO(spi_slave_if.MISO_ref),
        .rx_data(spi_slave_if.rx_data_ref),
        .rx_valid(spi_slave_if.rx_valid_ref)
    );

    bind SLAVE SPI_Slave_SVA SPI_Slave_SVA_inst (spi_slave_if);

    initial begin
        uvm_config_db #(virtual SPI_Slave_if)::set(null, "uvm_test_top", "SPI_Slave_if", spi_slave_if);
        run_test("SPI_Slave_test");
    end
endmodule