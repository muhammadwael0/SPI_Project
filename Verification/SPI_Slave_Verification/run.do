vlib work
vlog -f src_files.list +cover +define+DUT_SVA
vsim -voptargs=+acc work.top -cover -classdebug -uvmcontrol=all +UVM_VERBOSITY=UVM_MEDIUM
run 0
do wave.do

coverage save SPI_Slave.ucdb -onexit
run -all

# quit -sim
# vcover report SPI_Slave.ucdb -details -annotate -all -output coverage_report.txt