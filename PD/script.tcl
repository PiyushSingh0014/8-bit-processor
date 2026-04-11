set_attribute lib_search_path /home/vlsi/Desktop/524ec0014/foundary
set_attribute hdl_search_path /home/vlsi/Desktop/542ec0014/assingment10
set_attribute library fast_vdd1v0_basicCells.lib


read_hdl {alu.v Data_Memory.v Decode_Unit.v fetch_unit.v Register_File.v Writeback_Unit.v processor.v}


elaborate


define_clock -period 10000 -name clk [get_ports clk]
external_delay -input 0 -clock clk [all_inputs] 
external_delay -output 0 -clock clk [all_outputs]

syn_generic -effort medium

syn_map
syn_opt
gui_show
report_timing

report_area

report_power

gui_report_timing

gui_show

write_hdl > netlist.v 
write_sdc > constraint.sdc 
