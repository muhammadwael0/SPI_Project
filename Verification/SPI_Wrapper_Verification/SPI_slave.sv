import shared_pkg::*;

module SLAVE (
input clk, rst_n, SS_n, tx_valid, MOSI,
input [7:0] tx_data,
output reg MISO, rx_valid,
output reg [9:0] rx_data
);

reg [3:0] counter;
reg       received_address;

SPI_State_e cs, ns;

always @(posedge clk) begin
    if (~rst_n) begin
        cs <= shared_pkg::IDLE;
    end
    else begin
        cs <= ns;
    end
end

always @(*) begin
    case (cs)
        shared_pkg::IDLE : begin
            if (SS_n)
                ns = shared_pkg::IDLE;
            else
                ns = shared_pkg::CHK_CMD;
        end
        shared_pkg::CHK_CMD : begin
            if (SS_n)
                ns = shared_pkg::IDLE;
            else begin
                if (~MOSI)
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
            if (SS_n)
                ns = shared_pkg::IDLE;
            else
                ns = shared_pkg::WRITE;
        end
        shared_pkg::READ_ADD : begin
            if (SS_n)
                ns = shared_pkg::IDLE;
            else
                ns = shared_pkg::READ_ADD;
        end
        shared_pkg::READ_DATA : begin
            if (SS_n)
                ns = shared_pkg::IDLE;
            else
                ns = shared_pkg::READ_DATA;
        end
    endcase
end

always @(posedge clk) begin
    if (~rst_n) begin 
        rx_data <= 0;
        rx_valid <= 0;
        received_address <= 0;
        MISO <= 0;
    end
    else begin
        case (cs)
            shared_pkg::IDLE : begin
                rx_valid <= 0;
            end
            shared_pkg::CHK_CMD : begin
                counter <= 10;      
            end
            shared_pkg::WRITE : begin
                if (counter > 0) begin
                    rx_data[counter-1] <= MOSI;
                    counter <= counter - 1;
                end
                else begin
                    rx_valid <= 1;
                end
            end
            shared_pkg::READ_ADD : begin
                if (counter > 0) begin
                    rx_data[counter-1] <= MOSI;
                    counter <= counter - 1;
                end
                else begin
                    rx_valid <= 1;
                    received_address <= 1;
                end
            end
            shared_pkg::READ_DATA : begin
                if (tx_valid) begin
                    rx_valid <= 0;
                    if (counter > 0) begin
                        MISO <= tx_data[counter-1];
                        counter <= counter - 1;
                    end
                    else begin
                        received_address <= 0;
                    end
                end
                else begin
                    if (counter > 0 && ~rx_valid) begin     // fix 
                        rx_data[counter-1] <= MOSI;
                        counter <= counter - 1;
                    end
                    else begin
                        rx_valid <= 1;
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
            (cs == shared_pkg::CHK_CMD && ~MOSI ##1 ~MOSI) or
            (cs == shared_pkg::CHK_CMD && MOSI ##1 MOSI); 
        endsequence

        // properties
        property IDLE_CHK_CMD;
            @(posedge clk) disable iff (~rst_n) (cs == shared_pkg::IDLE && ~SS_n) |=> (cs == shared_pkg::CHK_CMD); 
        endproperty

        property CHK_CMD_WRITE_Read;
            @(posedge clk) disable iff (~rst_n) (cs == shared_pkg::CHK_CMD && ~SS_n) |=> (cs == shared_pkg::WRITE || cs == shared_pkg::READ_DATA || cs == shared_pkg::READ_ADD); 
        endproperty

        property WRITE_IDLE;
            @(posedge clk) disable iff (~rst_n) (cs == shared_pkg::WRITE && SS_n) |=> (cs == shared_pkg::IDLE); 
        endproperty

        property READ_ADD_IDLE;
            @(posedge clk) disable iff (~rst_n) (cs == shared_pkg::READ_ADD && SS_n) |=> (cs == shared_pkg::IDLE); 
        endproperty

        property READ_DATA_IDLE;
            @(posedge clk) disable iff (~rst_n) (cs == shared_pkg::READ_DATA && SS_n) |=> (cs == shared_pkg::IDLE); 
        endproperty

        property CHK_CMD_WRITE;
            @(posedge clk) disable iff (~rst_n) (cs == shared_pkg::CHK_CMD && ~SS_n && ~MOSI) |=> (cs == shared_pkg::WRITE); 
        endproperty

        property CHK_CMD_READ_ADD;
            @(posedge clk) disable iff (~rst_n) 
            (cs == shared_pkg::CHK_CMD && ~SS_n && MOSI && ~received_address) |=> (cs == shared_pkg::READ_ADD); 
        endproperty

        property CHK_CMD_READ_DATA;
            @(posedge clk) disable iff (~rst_n) (cs == shared_pkg::CHK_CMD && ~SS_n && MOSI && received_address) |=> (cs == shared_pkg::READ_DATA); 
        endproperty

        property rx_valid_normal;
            @(posedge clk) disable iff (~rst_n) 
            rx_valid_normal_sequence |-> ##11 (rx_valid == 1) ##[1:$] (SS_n == 1);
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