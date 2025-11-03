interface SPRAM_if(clk);
    input bit clk;

    parameter MEM_DEPTH = 256;
    parameter ADDR_SIZE = 8;

    logic [ADDR_SIZE+1:0] din;
    logic rst_n, rx_valid;

    logic [ADDR_SIZE-1:0] dout;
    logic tx_valid;

    logic [ADDR_SIZE-1:0] dout_ref;
    logic tx_valid_ref;

    modport DUT (
        input clk, din, rst_n, rx_valid,
        output dout, tx_valid
    );
    
endinterface