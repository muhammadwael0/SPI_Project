import shared_pkg::*;

module SPRAM_SVA(SPRAM_if spram_if);
    // properties
    property check_reset;
        @(posedge spram_if.clk) (~spram_if.rst_n) |=> (spram_if.dout == 0 && spram_if.tx_valid == 0);
    endproperty

    property check_tx_valid_blocked;
        @(posedge spram_if.clk)
        disable iff (~spram_if.rst_n)
        (spram_if.din[spram_if.ADDR_SIZE+1:spram_if.ADDR_SIZE] inside {shared_pkg::WR_ADD, shared_pkg::WR_DAT, shared_pkg::RD_ADD} && spram_if.rx_valid) 
        |=> (spram_if.tx_valid == 0);
    endproperty

    property check_tx_valid_active;
        @(posedge spram_if.clk)
        disable iff (~spram_if.rst_n)
        (spram_if.din[spram_if.ADDR_SIZE+1:spram_if.ADDR_SIZE] == shared_pkg::RD_DAT && spram_if.rx_valid) |=> (spram_if.tx_valid ##[1:$] ~spram_if.tx_valid);
    endproperty

    property check_Write_Add_Data;
        @(posedge spram_if.clk)
        disable iff (~spram_if.rst_n)
        (spram_if.din[spram_if.ADDR_SIZE+1:spram_if.ADDR_SIZE] == shared_pkg::WR_ADD) 
        |-> ##[1:$] (spram_if.din[spram_if.ADDR_SIZE+1:spram_if.ADDR_SIZE] == shared_pkg::WR_DAT);
    endproperty

    property check_Read_Add_Data;
        @(posedge spram_if.clk)
        disable iff (~spram_if.rst_n)
        (spram_if.din[spram_if.ADDR_SIZE+1:spram_if.ADDR_SIZE] == shared_pkg::RD_ADD) 
        |-> ##[1:$] (spram_if.din[spram_if.ADDR_SIZE+1:spram_if.ADDR_SIZE] == shared_pkg::RD_DAT);
    endproperty

    // assertions
    check_reset_sa:             assert property (check_reset);
    check_tx_valid_blocked_sa:  assert property (check_tx_valid_blocked);
    check_tx_valid_active_sa:   assert property (check_tx_valid_active);
    check_Write_Add_Data_sa:    assert property (check_Write_Add_Data);
    check_Read_Add_Data_sa:     assert property (check_Read_Add_Data);

    // cover assertions
    check_reset_cv:             cover property (check_reset);
    check_tx_valid_blocked_cv:  cover property (check_tx_valid_blocked);
    check_tx_valid_active_cv:   cover property (check_tx_valid_active);
    check_Write_Add_Data_cv:    cover property (check_Write_Add_Data);
    check_Read_Add_Data_cv:     cover property (check_Read_Add_Data);

endmodule