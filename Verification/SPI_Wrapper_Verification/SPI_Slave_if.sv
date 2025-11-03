interface SPI_Slave_if (clk);
    input bit clk;

    logic MOSI, rst_n, SS_n, tx_valid;
    logic [7:0] tx_data;
    logic [9:0] rx_data;
    logic rx_valid, MISO;

    logic [9:0] rx_data_ref;
    logic rx_valid_ref, MISO_ref;

    modport DUT (
        input clk, rst_n, SS_n, tx_data, tx_valid, MOSI,
        output MISO, rx_data, rx_valid
    );

endinterface