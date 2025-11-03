onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -radix binary -radixshowbase 0 /top/spi_slave_if/clk
add wave -noupdate -divider Inputs
add wave -noupdate -radix binary -radixshowbase 0 /top/spi_slave_if/rst_n
add wave -noupdate -radix binary -radixshowbase 0 /top/spi_slave_if/SS_n
add wave -noupdate -radix binary -radixshowbase 0 /top/spi_slave_if/MOSI
add wave -noupdate -radix binary -radixshowbase 0 /top/spi_slave_if/tx_valid
add wave -noupdate /top/spi_slave_if/tx_data
add wave -noupdate -divider Outputs
add wave -noupdate -radix binary -radixshowbase 0 /top/spi_slave_if/rx_valid
add wave -noupdate -radix binary -radixshowbase 0 /top/spi_slave_if/rx_valid_ref
add wave -noupdate /top/spi_slave_if/rx_data
add wave -noupdate /top/spi_slave_if/rx_data_ref
add wave -noupdate -radix binary -radixshowbase 0 /top/spi_slave_if/MISO
add wave -noupdate -radix binary -radixshowbase 0 /top/spi_slave_if/MISO_ref
add wave -noupdate -divider {Dut signals}
add wave -noupdate -radix unsigned -radixshowbase 0 /top/dut/counter
add wave -noupdate -radix binary -radixshowbase 0 /top/dut/received_address
add wave -noupdate /top/dut/cs
add wave -noupdate /top/dut/ns
add wave -noupdate -divider {Seq_item Counter}
add wave -noupdate -radix unsigned -radixshowbase 0 /SPI_Slave_seq_item_pkg::SPI_Slave_seq_item::count_cycles
add wave -noupdate /uvm_root/uvm_test_top/main_seq.seq_item.MOSI_data
add wave -noupdate -divider {Error Track}
add wave -noupdate -radix unsigned -radixshowbase 0 /uvm_root/uvm_test_top/env/sb/correct_count
add wave -noupdate -radix unsigned -radixshowbase 0 /uvm_root/uvm_test_top/env/sb/error_count
add wave -noupdate -divider Assertions
add wave -noupdate /top/dut/IDLE_CHK_CMD_sa
add wave -noupdate /top/dut/CHK_CMD_WRITE_Read_sa
add wave -noupdate /top/dut/WRITE_IDLE_sa
add wave -noupdate /top/dut/READ_ADD_IDLE_sa
add wave -noupdate /top/dut/READ_DATA_IDLE_sa
add wave -noupdate /top/dut/CHK_CMD_WRITE_sa
add wave -noupdate /top/dut/CHK_CMD_READ_ADD_sa
add wave -noupdate /top/dut/CHK_CMD_READ_DATA_sa
add wave -noupdate /top/dut/rx_valid_normal_sa
add wave -noupdate /top/dut/SPI_Slave_SVA_inst/MISO_reset_sa
add wave -noupdate /top/dut/SPI_Slave_SVA_inst/rx_valid_reset_sa
add wave -noupdate /top/dut/SPI_Slave_SVA_inst/rx_data_reset_sa
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {52465 ns} 0}
quietly wave cursor active 1
configure wave -namecolwidth 199
configure wave -valuecolwidth 100
configure wave -justifyvalue left
configure wave -signalnamewidth 1
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ns
update
WaveRestoreZoom {0 ns} {105011 ns}
