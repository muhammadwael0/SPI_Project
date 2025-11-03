module SPI_Wrapper_SVA(SPI_Wrapper_if spi_wrapper_if);
    // properties
    property MISO_reset;
        @(posedge spi_wrapper_if.clk) (spi_wrapper_if.rst_n == 0) |=> (spi_wrapper_if.MISO == 0);
    endproperty

    // assertions
    MISO_reset_sa: assert property (MISO_reset);

    // cover assertions
    MISO_reset_cv: cover property (MISO_reset);

endmodule