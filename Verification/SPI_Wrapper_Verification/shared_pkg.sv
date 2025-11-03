package shared_pkg;
    typedef enum bit [2:0] {IDLE, CHK_CMD, WRITE, READ_ADD, READ_DATA} SPI_State_e;

    parameter MEM_DEPTH = 256;
    parameter ADDR_SIZE = 8;

    parameter WR_ADD = 2'b00;
    parameter WR_DAT = 2'b01;
    parameter RD_ADD = 2'b10;
    parameter RD_DAT = 2'b11;

endpackage