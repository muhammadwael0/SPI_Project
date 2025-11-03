import shared_pkg::*;

module RAM (SPRAM_if.DUT spram_if);

reg [spram_if.ADDR_SIZE-1:0] MEM [spram_if.MEM_DEPTH:0];

reg [spram_if.ADDR_SIZE-1:0] Rd_Addr, Wr_Addr;

always @(posedge spram_if.clk) begin
    if (~spram_if.rst_n) begin
        spram_if.dout <= 0;
        spram_if.tx_valid <= 0;
        Rd_Addr <= 0;
        Wr_Addr <= 0;
    end
    else                                        
        if (spram_if.rx_valid) begin
            case (spram_if.din[spram_if.ADDR_SIZE+1:spram_if.ADDR_SIZE])
                shared_pkg::WR_ADD : Wr_Addr <= spram_if.din[spram_if.ADDR_SIZE-1:0];
                shared_pkg::WR_DAT : MEM[Wr_Addr] <= spram_if.din[spram_if.ADDR_SIZE-1:0];
                shared_pkg::RD_ADD : Rd_Addr <= spram_if.din[spram_if.ADDR_SIZE-1:0];
                shared_pkg::RD_DAT : spram_if.dout <= MEM[Rd_Addr];                     // fix
                default : spram_if.dout <= 0;                                           // no need
            endcase
            spram_if.tx_valid <= (spram_if.din[spram_if.ADDR_SIZE+1] && spram_if.din[spram_if.ADDR_SIZE]) ? 1'b1 : 1'b0;
        end
end
    `ifdef DUT_SVA
        property check_reset_internel;
            @(posedge spram_if.clk) (~spram_if.rst_n) |=> (Rd_Addr == 0 && Wr_Addr == 0);
        endproperty

        property check_write_add;
            @(posedge spram_if.clk) disable iff (~spram_if.rst_n) 
            (spram_if.din[spram_if.ADDR_SIZE+1:spram_if.ADDR_SIZE] == shared_pkg::WR_ADD && spram_if.rx_valid) |=> (Wr_Addr == $past(spram_if.din[spram_if.ADDR_SIZE-1:0]));
        endproperty

        property check_read_add;
            @(posedge spram_if.clk) disable iff (~spram_if.rst_n) 
            (spram_if.din[spram_if.ADDR_SIZE+1:spram_if.ADDR_SIZE] == shared_pkg::RD_ADD && spram_if.rx_valid) |=> (Rd_Addr == $past(spram_if.din[spram_if.ADDR_SIZE-1:0]));
        endproperty

        check_reset_internel_sa: assert property (check_reset_internel); 
        check_write_add_sa: assert property (check_write_add); 
        check_read_add_sa: assert property (check_read_add); 

        check_reset_internel_cv: cover property (check_reset_internel); 
        check_write_add_cv: cover property (check_write_add); 
        check_read_add_cv: cover property (check_read_add); 

    `endif
endmodule

///////////////////////////////////////////////////////
// What i have done to design

// 1- change .v -> .sv and add design assertions 
// 2- add needed parameters to make the RTL parameterized
// 3- when reading you were reading from Wr_Add instead of Rd_Add            {Bug}
// 4- import shared pkg so we can use its shared parameters
// 5- move tx_valid output inside if so we don't need to recheck rx_valid    {enhance}
///////////////////////////////////////////////////////