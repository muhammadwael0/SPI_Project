module SPI_Wrapper_GM (
    input clk, rst_n,
    input SS_n,
    input MOSI,
    output MISO
);
    wire rx_valid, tx_valid;
    wire [9:0] rx_data;
    wire [7:0] tx_data;

    SPI_Slave_GM SS1 (.clk(clk), .rst_n(rst_n), .SS_n(SS_n), .MISO(MISO), .MOSI(MOSI), .tx_data(tx_data), .tx_valid(tx_valid), .rx_data(rx_data), .rx_valid(rx_valid));

    SPRAM_GM SRAM (.clk(clk), .rst_n(rst_n), .D_in(rx_data), .rx_valid(rx_valid), .D_out(tx_data), .tx_valid(tx_valid));

endmodule