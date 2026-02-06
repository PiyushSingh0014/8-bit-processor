

set_attribute lib_search_path /home/IIITDMK/Desktop/524ec0014/foundary
set_attribute hdl_search_path /home/IIITDMK/Desktop/524ec0014/CLA_2/with_pipeline
set_attribute library fast_vdd1v0_basicCells.lib

read_hdl {buffer_cell.v mux_4x1.v dot_operator.v d_register.v cla_structural_pipelined.v }
elaborate 







#read_sdc /home/basari/gate_testt/verilog/delay_constraints.g

syn_generic -effort low 

syn_map
syn_opt
gui_report_timing
gui_show

report_power
report_area
