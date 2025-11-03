vlib work
vlog -f src_files.list +cover +define+DUT_SVA
vsim -voptargs=+acc work.top -cover -classdebug -uvmcontrol=all +UVM_VERBOSITY=UVM_MEDIUM

coverage save SPRAM.ucdb -onexit
run 0
do wave.do
run -all

coverage exclude -src SPRAM.sv -line 23 -code b
coverage exclude -src SPRAM.sv -line 23 -code s

# quit -sim
# vcover report SPRAM.ucdb -details -annotate -all -output coverage_report.txt