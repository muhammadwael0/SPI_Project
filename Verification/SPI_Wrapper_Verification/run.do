vlib work
vlog -f src_files.list +cover +define+DUT_SVA
vsim -voptargs=+acc work.top -cover -classdebug -uvmcontrol=all +UVM_VERBOSITY=UVM_MEDIUM -solvefaildebug=2
run 0
do wave.do

coverage save SPI_Wrapper.ucdb -onexit
run -all

# quit -sim
# vcover report SPI_Wrapper.ucdb -details -annotate -all -output coverage_report.txt