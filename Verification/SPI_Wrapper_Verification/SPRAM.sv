import shared_pkg::*;

module RAM (
input clk, rst_n, rx_valid,
input [shared_pkg::ADDR_SIZE+1:0] din,
output reg [shared_pkg::ADDR_SIZE-1:0] dout,
output reg tx_valid
);

reg [shared_pkg::ADDR_SIZE-1:0] MEM [shared_pkg::MEM_DEPTH:0];

reg [shared_pkg::ADDR_SIZE-1:0] Rd_Addr, Wr_Addr;

always @(posedge clk) begin
    if (~rst_n) begin
        dout <= 0;
        tx_valid <= 0;
        Rd_Addr <= 0;
        Wr_Addr <= 0;
    end
    else                                           
        if (rx_valid) begin
            case (din[shared_pkg::ADDR_SIZE+1:shared_pkg::ADDR_SIZE])
                shared_pkg::WR_ADD : Wr_Addr <= din[shared_pkg::ADDR_SIZE-1:0];
                shared_pkg::WR_DAT : MEM[Wr_Addr] <= din[shared_pkg::ADDR_SIZE-1:0]; 
                shared_pkg::RD_ADD : Rd_Addr <= din[shared_pkg::ADDR_SIZE-1:0];
                shared_pkg::RD_DAT : dout <= MEM[Rd_Addr];            
                default : dout <= 0;                                                    // no need
            endcase
            tx_valid <= (din[shared_pkg::ADDR_SIZE+1] && din[shared_pkg::ADDR_SIZE]) ? 1'b1 : 1'b0;
        end
end
    `ifdef DUT_SVA
        property check_reset_internel;
            @(posedge clk) (~rst_n) |=> (Rd_Addr == 0 && Wr_Addr == 0);
        endproperty

        property check_write_add;
            @(posedge clk) disable iff (~rst_n) 
            (din[shared_pkg::ADDR_SIZE+1:shared_pkg::ADDR_SIZE] == shared_pkg::WR_ADD && rx_valid) |=> (Wr_Addr == $past(din[shared_pkg::ADDR_SIZE-1:0]));
        endproperty

        property check_read_add;
            @(posedge clk) disable iff (~rst_n) 
            (din[shared_pkg::ADDR_SIZE+1:shared_pkg::ADDR_SIZE] == shared_pkg::RD_ADD && rx_valid) |=> (Rd_Addr == $past(din[shared_pkg::ADDR_SIZE-1:0]));
        endproperty

        check_reset_internel_sa: assert property (check_reset_internel); 
        check_write_add_sa: assert property (check_write_add); 
        check_read_add_sa: assert property (check_read_add); 

        check_reset_internel_cv: cover property (check_reset_internel); 
        check_write_add_cv: cover property (check_write_add); 
        check_read_add_cv: cover property (check_read_add); 

    `endif
endmodule