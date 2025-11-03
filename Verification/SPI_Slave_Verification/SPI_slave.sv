import shared_pkg::*;

module SLAVE (SPI_Slave_if.DUT spi_slave_if);

reg [3:0] counter;
reg       received_address;

SPI_State_e cs, ns;

always @(posedge spi_slave_if.clk) begin
    if (~spi_slave_if.rst_n) begin
        cs <= shared_pkg::IDLE;
    end
    else begin
        cs <= ns;
    end
end

always @(*) begin
    case (cs)
        shared_pkg::IDLE : begin               
            if (spi_slave_if.SS_n)
                ns = shared_pkg::IDLE;
            else
                ns = shared_pkg::CHK_CMD;
        end
        shared_pkg::CHK_CMD : begin
            if (spi_slave_if.SS_n)
                ns = shared_pkg::IDLE;
            else begin
                if (~spi_slave_if.MOSI)
                    ns = shared_pkg::WRITE;
                else begin
                    if (~received_address)                      // fix
                        ns = shared_pkg::READ_ADD; 
                    else
                        ns = shared_pkg::READ_DATA;
                end
            end
        end
        shared_pkg::WRITE : begin
            if (spi_slave_if.SS_n)
                ns = shared_pkg::IDLE;
            else
                ns = shared_pkg::WRITE;
        end
        shared_pkg::READ_ADD : begin
            if (spi_slave_if.SS_n)
                ns = shared_pkg::IDLE;
            else
                ns = shared_pkg::READ_ADD;
        end
        shared_pkg::READ_DATA : begin
            if (spi_slave_if.SS_n)
                ns = shared_pkg::IDLE;
            else
                ns = shared_pkg::READ_DATA;
        end
        default: ns = shared_pkg::IDLE;                         // enhance
    endcase
end

always @(posedge spi_slave_if.clk) begin
    if (~spi_slave_if.rst_n) begin 
        spi_slave_if.rx_data <= 0;
        spi_slave_if.rx_valid <= 0;
        received_address <= 0;
        spi_slave_if.MISO <= 0;
    end
    else begin
        case (cs)
            shared_pkg::IDLE : begin
                spi_slave_if.rx_valid <= 0;
            end
            shared_pkg::CHK_CMD : begin
                counter <= 10;      
            end
            shared_pkg::WRITE : begin
                if (counter > 0) begin
                    spi_slave_if.rx_data[counter-1] <= spi_slave_if.MOSI;
                    counter <= counter - 1;
                end
                else begin
                    spi_slave_if.rx_valid <= 1;
                end
            end
            shared_pkg::READ_ADD : begin
                if (counter > 0) begin
                    spi_slave_if.rx_data[counter-1] <= spi_slave_if.MOSI;
                    counter <= counter - 1;
                end
                else begin
                    spi_slave_if.rx_valid <= 1;
                    received_address <= 1;
                end
            end
            shared_pkg::READ_DATA : begin
                if (spi_slave_if.tx_valid) begin
                    spi_slave_if.rx_valid <= 0;
                    if (counter > 0) begin
                        spi_slave_if.MISO <= spi_slave_if.tx_data[counter-1];
                        counter <= counter - 1;
                    end
                    else begin
                        received_address <= 0;
                    end
                end
                else begin
                    if (counter > 0 && ~spi_slave_if.rx_valid) begin                             // fix 
                        spi_slave_if.rx_data[counter-1] <= spi_slave_if.MOSI;
                        counter <= counter - 1;
                    end
                    else begin
                        spi_slave_if.rx_valid <= 1;
                        counter <= 8;
                    end
                end
            end
        endcase
    end
end

    // using Conditional Compilation for separating SVA from DUT 
    `ifdef DUT_SVA
        // sequences
        sequence rx_valid_normal_sequence;
            (cs == shared_pkg::CHK_CMD && ~spi_slave_if.MOSI ##1 ~spi_slave_if.MOSI) or
            (cs == shared_pkg::CHK_CMD && spi_slave_if.MOSI ##1 spi_slave_if.MOSI); 
        endsequence

        // properties
        property IDLE_CHK_CMD;
            @(posedge spi_slave_if.clk) disable iff (~spi_slave_if.rst_n) (cs == shared_pkg::IDLE && ~spi_slave_if.SS_n) |=> (cs == shared_pkg::CHK_CMD); 
        endproperty

        property CHK_CMD_WRITE_Read;
            @(posedge spi_slave_if.clk) disable iff (~spi_slave_if.rst_n) (cs == shared_pkg::CHK_CMD && ~spi_slave_if.SS_n) |=> (cs == shared_pkg::WRITE || cs == shared_pkg::READ_DATA || cs == shared_pkg::READ_ADD); 
        endproperty

        property WRITE_IDLE;
            @(posedge spi_slave_if.clk) disable iff (~spi_slave_if.rst_n) (cs == shared_pkg::WRITE && spi_slave_if.SS_n) |=> (cs == shared_pkg::IDLE); 
        endproperty

        property READ_ADD_IDLE;
            @(posedge spi_slave_if.clk) disable iff (~spi_slave_if.rst_n) (cs == shared_pkg::READ_ADD && spi_slave_if.SS_n) |=> (cs == shared_pkg::IDLE); 
        endproperty

        property READ_DATA_IDLE;
            @(posedge spi_slave_if.clk) disable iff (~spi_slave_if.rst_n) (cs == shared_pkg::READ_DATA && spi_slave_if.SS_n) |=> (cs == shared_pkg::IDLE); 
        endproperty

        property CHK_CMD_WRITE;
            @(posedge spi_slave_if.clk) disable iff (~spi_slave_if.rst_n) (cs == shared_pkg::CHK_CMD && ~spi_slave_if.SS_n && ~spi_slave_if.MOSI) |=> (cs == shared_pkg::WRITE); 
        endproperty

        property CHK_CMD_READ_ADD;
            @(posedge spi_slave_if.clk) disable iff (~spi_slave_if.rst_n) 
            (cs == shared_pkg::CHK_CMD && ~spi_slave_if.SS_n && spi_slave_if.MOSI && ~received_address) |=> (cs == shared_pkg::READ_ADD); 
        endproperty

        property CHK_CMD_READ_DATA;
            @(posedge spi_slave_if.clk) disable iff (~spi_slave_if.rst_n) (cs == shared_pkg::CHK_CMD && ~spi_slave_if.SS_n && spi_slave_if.MOSI && received_address) |=> (cs == shared_pkg::READ_DATA); 
        endproperty

        property rx_valid_normal;
            @(posedge spi_slave_if.clk) disable iff (~spi_slave_if.rst_n) 
            rx_valid_normal_sequence |-> ##11 (spi_slave_if.rx_valid == 1) ##[1:$] (spi_slave_if.SS_n == 1);
        endproperty

        // assertions
        IDLE_CHK_CMD_sa:        assert property (IDLE_CHK_CMD);
        CHK_CMD_WRITE_Read_sa:  assert property (CHK_CMD_WRITE_Read);
        WRITE_IDLE_sa:          assert property (WRITE_IDLE);
        READ_ADD_IDLE_sa:       assert property (READ_ADD_IDLE);
        READ_DATA_IDLE_sa:      assert property (READ_DATA_IDLE);
        CHK_CMD_WRITE_sa:       assert property (CHK_CMD_WRITE);
        CHK_CMD_READ_ADD_sa:    assert property (CHK_CMD_READ_ADD);
        CHK_CMD_READ_DATA_sa:   assert property (CHK_CMD_READ_DATA);
        rx_valid_normal_sa:     assert property (rx_valid_normal);

        // cover assertions
        IDLE_CHK_CMD_cv:        cover property (IDLE_CHK_CMD);
        CHK_CMD_WRITE_Read_cv:  cover property (CHK_CMD_WRITE_Read);
        WRITE_IDLE_cv:          cover property (WRITE_IDLE);
        READ_ADD_IDLE_cv:       cover property (READ_ADD_IDLE);
        READ_DATA_IDLE_cv:      cover property (READ_DATA_IDLE);
        CHK_CMD_WRITE_cv:       cover property (CHK_CMD_WRITE);
        CHK_CMD_READ_ADD_cv:    cover property (CHK_CMD_READ_ADD);
        CHK_CMD_READ_DATA_cv:   cover property (CHK_CMD_READ_ADD);
        rx_valid_normal_cv:     cover property (rx_valid_normal);
    `endif

endmodule

//////////////////////////////////////////////////////////////////////////////////////
// What i have done to design
//////////////////////////////////////////////////////////////
// 1- change .v -> .sv and add design assertions 
// 2- make FSM states enum so we can visualize the wave 
// 3- add not to received_address                                   { fix }
// 4- check on rx_valid to wait for tx_valid                        { fix }
// 5- not covered all cases in combinational case result in latch   { enhance }
//////////////////////////////////////////////////////////////////////////////////////