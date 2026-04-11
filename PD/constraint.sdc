# ####################################################################

#  Created by Genus(TM) Synthesis Solution 20.11-s111_1 on Thu Apr 02 12:55:06 IST 2026

# ####################################################################

set sdc_version 2.0

set_units -capacitance 1000fF
set_units -time 1000ps

# Set the current design
current_design processor_top

create_clock -name "clk" -period 10.0 -waveform {0.0 5.0} [get_ports clk]
set_clock_gating_check -setup 0.0 
set_input_delay -clock [get_clocks clk] -add_delay 0.0 [get_ports {load_inst[0]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.0 [get_ports {load_inst[1]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.0 [get_ports {load_inst[2]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.0 [get_ports {load_inst[3]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.0 [get_ports {load_inst[4]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.0 [get_ports {load_inst[5]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.0 [get_ports {load_inst[6]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.0 [get_ports {load_inst[7]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.0 [get_ports {load_inst[8]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.0 [get_ports {load_inst[9]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.0 [get_ports {load_inst[10]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.0 [get_ports {load_inst[11]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.0 [get_ports {load_inst[12]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.0 [get_ports {load_inst[13]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.0 [get_ports {load_inst[14]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.0 [get_ports {load_inst[15]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.0 [get_ports {load_inst[16]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.0 [get_ports {load_inst[17]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.0 [get_ports {load_inst[18]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.0 [get_ports {load_inst[19]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.0 [get_ports {load_inst[20]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.0 [get_ports {load_inst[21]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.0 [get_ports {load_inst[22]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.0 [get_ports {load_inst[23]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.0 [get_ports {load_inst[24]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.0 [get_ports {load_inst[25]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.0 [get_ports {load_inst[26]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.0 [get_ports {load_inst[27]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.0 [get_ports {load_inst[28]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.0 [get_ports {load_inst[29]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.0 [get_ports {load_inst[30]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.0 [get_ports {load_inst[31]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.0 [get_ports load_en]
set_input_delay -clock [get_clocks clk] -add_delay 0.0 [get_ports reset]
set_input_delay -clock [get_clocks clk] -add_delay 0.0 [get_ports clk]
set_output_delay -clock [get_clocks clk] -add_delay 0.0 [get_ports test_write_en]
set_output_delay -clock [get_clocks clk] -add_delay 0.0 [get_ports {test_reg_addr[0]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.0 [get_ports {test_reg_addr[1]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.0 [get_ports {test_reg_addr[2]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.0 [get_ports {test_reg_addr[3]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.0 [get_ports {test_reg_addr[4]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.0 [get_ports {test_data_out[0]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.0 [get_ports {test_data_out[1]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.0 [get_ports {test_data_out[2]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.0 [get_ports {test_data_out[3]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.0 [get_ports {test_data_out[4]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.0 [get_ports {test_data_out[5]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.0 [get_ports {test_data_out[6]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.0 [get_ports {test_data_out[7]}]
set_wire_load_mode "enclosed"
