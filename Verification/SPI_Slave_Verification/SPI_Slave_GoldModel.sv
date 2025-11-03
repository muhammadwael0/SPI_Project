module SPI_Slave_GM #(
    parameter IDLE = 0,
    parameter CHK_CMD = 1,
    parameter WRITE = 2,
    parameter READ_ADD = 3,
    parameter READ_DATA = 4
)(
    input clk, rst_n,
    input SS_n,
    input [7:0] tx_data,
    input tx_valid,
    input MOSI,
    output reg MISO,
    output reg [9:0] rx_data,
    output reg rx_valid
);
    reg [2:0] cs, ns;
    reg ADD_SAVED;
    reg [3:0] counter; // 10 -> 0

    // state memory
    always @(posedge clk) begin
        if (~rst_n)
            cs <= IDLE;
        else
            cs <= ns;
    end

    // next state block
    always @(*) begin
        case (cs)
            IDLE: begin
                if (SS_n == 1'b0)
                    ns = CHK_CMD;
                else
                    ns = IDLE;
            end
            CHK_CMD: begin
                if (SS_n == 1'b0) begin
                    if (MOSI == 1'b1 && ADD_SAVED == 1'b0)
                        ns = READ_ADD;
                    else if (MOSI == 1'b1 && ADD_SAVED == 1'b1)
                        ns = READ_DATA;
                    else
                        ns = WRITE;
                end
                else
                    ns = IDLE;
            end
            WRITE: begin
                if (SS_n == 1'b1)
                    ns = IDLE;
                else
                    ns = WRITE;
            end
            READ_DATA: begin
                if (SS_n == 1'b1)
                    ns = IDLE;
                else
                    ns = READ_DATA;
            end
            READ_ADD: begin
                if (SS_n == 1'b1)
                    ns = IDLE;
                else
                    ns = READ_ADD;
            end
            default: ns = IDLE;
        endcase
    end

    // output block
    always @(posedge clk) begin
        if (~rst_n) begin 
            rx_data <= 0;
            rx_valid <= 0;
            ADD_SAVED <= 0;
            MISO <= 0;
        end
        else begin
            case (cs)
                IDLE : begin
                    rx_valid <= 0;
                end
                CHK_CMD : begin
                    counter <= 10;      
                end
                WRITE : begin
                    if (counter > 0) begin
                        rx_data[counter-1] <= MOSI;
                        counter <= counter - 1;
                    end
                    else begin
                        rx_valid <= 1;
                    end
                end
                READ_ADD : begin
                    if (counter > 0) begin
                        rx_data[counter-1] <= MOSI;
                        counter <= counter - 1;
                    end
                    else begin
                        rx_valid <= 1;
                        ADD_SAVED <= 1;
                    end
                end
                READ_DATA : begin
                    if (tx_valid) begin
                        rx_valid <= 0;
                        if (counter > 0) begin
                            MISO <= tx_data[counter-1];
                            counter <= counter - 1;
                        end
                        else begin
                            ADD_SAVED <= 0;
                        end
                    end
                    else begin
                        if (counter > 0 && ~rx_valid) begin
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

endmodule