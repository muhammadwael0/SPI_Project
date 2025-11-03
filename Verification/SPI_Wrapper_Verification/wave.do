onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -radix binary -radixshowbase 0 /top/spi_wrapper_if/clk
add wave -noupdate -divider {Wrapper Input}
add wave -noupdate -radix binary -radixshowbase 0 /top/spi_wrapper_if/rst_n
add wave -noupdate -radix binary -radixshowbase 0 /top/spi_wrapper_if/SS_n
add wave -noupdate -radix binary -radixshowbase 0 /top/spi_wrapper_if/MOSI
add wave -noupdate -divider {Wrapper Output}
add wave -noupdate -radix binary -radixshowbase 0 /top/spi_wrapper_if/MISO
add wave -noupdate -radix binary -radixshowbase 0 /top/spi_wrapper_if/MISO_ref
add wave -noupdate -divider {WRAPPER INT SIGNALS}
add wave -noupdate -radix binary -radixshowbase 0 /top/dut/rx_valid
add wave -noupdate -radix binary -radixshowbase 0 /top/gold_model/rx_valid
add wave -noupdate /top/dut/rx_data_din
add wave -noupdate /top/gold_model/rx_data
add wave -noupdate -radix binary -radixshowbase 0 /top/dut/tx_valid
add wave -noupdate -radix binary -radixshowbase 0 /top/gold_model/tx_valid
add wave -noupdate /top/dut/tx_data_dout
add wave -noupdate /top/gold_model/tx_data
add wave -noupdate -divider {SLAVE INT SIGNALS}
add wave -noupdate -radix unsigned -radixshowbase 0 /top/dut/SLAVE_instance/counter
add wave -noupdate -radix binary -radixshowbase 0 /top/dut/SLAVE_instance/received_address
add wave -noupdate /top/dut/SLAVE_instance/cs
add wave -noupdate /top/dut/SLAVE_instance/ns
add wave -noupdate -divider {RAM INT SIGNALS}
add wave -noupdate /top/dut/RAM_instance/Wr_Addr
add wave -noupdate /top/dut/RAM_instance/Rd_Addr
add wave -noupdate /top/dut/RAM_instance/MEM
add wave -noupdate -divider {Error Track}
add wave -noupdate -radix unsigned -radixshowbase 0 /uvm_root/uvm_test_top/wrapper_env/sb/correct_count
add wave -noupdate -radix unsigned -radixshowbase 0 /uvm_root/uvm_test_top/wrapper_env/sb/error_count
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {28264 ns} 0}
quietly wave cursor active 1
configure wave -namecolwidth 266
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
WaveRestoreZoom {27789 ns} {29573 ns}
