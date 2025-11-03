interface SPI_Wrapper_if (clk);
    input bit clk;

    logic MOSI, SS_n, rst_n;
    logic MISO;

    logic MISO_ref;

    modport DUT (
        input MOSI, SS_n, clk, rst_n,
        output MISO
    );

endinterface