module WRAPPER (SPI_Wrapper_if.DUT spi_wrapper_if);

wire [9:0] rx_data_din;
wire       rx_valid;
wire       tx_valid;
wire [7:0] tx_data_dout;

RAM RAM_instance (
    .clk(spi_wrapper_if.clk),
    .rst_n(spi_wrapper_if.rst_n), 
    .din(rx_data_din), 
    .rx_valid(rx_valid), 
    .dout(tx_data_dout), 
    .tx_valid(tx_valid)
);

SLAVE SLAVE_instance (
    .clk(spi_wrapper_if.clk),
    .rst_n(spi_wrapper_if.rst_n),
    .SS_n(spi_wrapper_if.SS_n),
    .tx_valid(tx_valid),
    .MOSI(spi_wrapper_if.MOSI),
    .tx_data(tx_data_dout),
    .rx_valid(rx_valid),
    .MISO(spi_wrapper_if.MISO),
    .rx_data(rx_data_din)
);

`ifdef DUT_SVA
    property MISO_Stable;
        @(posedge spi_wrapper_if.clk) disable iff (~spi_wrapper_if.rst_n)
        (tx_valid == 0) |=> $stable(spi_wrapper_if.MISO);
    endproperty

    MISO_Stable_sa: assert property (MISO_Stable);

    MISO_Stable_cv: cover property (MISO_Stable);
`endif
endmodule

///////////////////////////////////////////////////////
// What i have done to design

// 1- change .v -> .sv and add design assertions
// 2- add Wrapper interface
///////////////////////////////////////////////////////
