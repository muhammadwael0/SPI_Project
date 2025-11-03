import shared_pkg::*;

module SPI_Slave_SVA(SPI_Slave_if spi_slave_if);
    // Immediate 

    // properties
    property MISO_reset;
        @(posedge spi_slave_if.clk) (spi_slave_if.rst_n == 0) |=> (spi_slave_if.MISO == 0);
    endproperty

    property rx_valid_reset;
        @(posedge spi_slave_if.clk) (spi_slave_if.rst_n == 0) |=> (spi_slave_if.rx_data == 0);
    endproperty

    property rx_data_reset;
        @(posedge spi_slave_if.clk) (spi_slave_if.rst_n == 0) |=> (spi_slave_if.rx_valid == 0);
    endproperty

    // assertions
    MISO_reset_sa: assert property (MISO_reset);
    rx_valid_reset_sa: assert property (rx_valid_reset);
    rx_data_reset_sa: assert property (rx_data_reset);

    // cover assertions
    MISO_reset_cv: cover property (MISO_reset);
    rx_valid_reset_cv: cover property (rx_valid_reset);
    rx_data_reset_cv: cover property (rx_data_reset);

endmodule