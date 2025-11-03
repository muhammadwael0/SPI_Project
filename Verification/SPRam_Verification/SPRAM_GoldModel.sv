import shared_pkg::*;

module SPRAM_GM #(parameter MEM_DEPTH = 256, ADDR_SIZE = 8)(
    input clk, rst_n,
    input [ADDR_SIZE+1:0] D_in, // 10 Bits 2:8 , 2 -> for Control , 8 -> address Bus
    input rx_valid,
    output reg [ADDR_SIZE-1:0] D_out,
    output reg tx_valid
);
    reg [ADDR_SIZE-1:0] SP_RAM [MEM_DEPTH-1:0];

    reg [ADDR_SIZE-1:0] W_address;    // to Hold write address
    reg [ADDR_SIZE-1:0] R_address;    // to Hold read address

    always @(posedge clk) begin
        if (~rst_n) begin
            W_address <= 0;
            R_address <= 0;
            tx_valid <= 0;
            D_out <= 0;
        end
        else begin
            if (rx_valid) begin
                case (D_in[ADDR_SIZE+1:ADDR_SIZE])
                    shared_pkg::WR_ADD: begin 
                        W_address <= D_in[ADDR_SIZE-1:0];
                        tx_valid <= 1'b0;
                    end
                    shared_pkg::WR_DAT: begin 
                        SP_RAM[W_address] <= D_in[ADDR_SIZE-1:0];
                        tx_valid <= 1'b0;
                    end
                    shared_pkg::RD_ADD: begin 
                        R_address <= D_in[ADDR_SIZE-1:0];
                        tx_valid <= 1'b0;
                    end
                    shared_pkg::RD_DAT: begin 
                        D_out <= SP_RAM[R_address];
                        tx_valid <= 1'b1;
                    end
                endcase
            end
        end
    end    

endmodule