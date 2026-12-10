
# EXPERIMENTAL ONLY
# Assumption: Bank 14 and configuration banks use 3.3V.
# These settings are NOT verified against a physical board.

# Clock: 100 MHz
set_property PACKAGE_PIN P14 [get_ports clk]
set_property IOSTANDARD LVCMOS33 [get_ports clk]

# UART receiver input
set_property PACKAGE_PIN K16 [get_ports rx]
set_property IOSTANDARD LVCMOS33 [get_ports rx]

# Reset and FIFO read control
set_property PACKAGE_PIN L17 [get_ports reset_n]
set_property PACKAGE_PIN J15 [get_ports read_enable]
set_property IOSTANDARD LVCMOS33 [get_ports {reset_n read_enable}]

# FIFO data output
set_property PACKAGE_PIN J16 [get_ports {data_out[0]}]
set_property PACKAGE_PIN K17 [get_ports {data_out[1]}]
set_property PACKAGE_PIN L18 [get_ports {data_out[2]}]
set_property PACKAGE_PIN J14 [get_ports {data_out[3]}]
set_property PACKAGE_PIN K15 [get_ports {data_out[4]}]
set_property PACKAGE_PIN L15 [get_ports {data_out[5]}]
set_property PACKAGE_PIN M16 [get_ports {data_out[6]}]
set_property PACKAGE_PIN M17 [get_ports {data_out[7]}]

set_property IOSTANDARD LVCMOS33 [get_ports {data_out[0]}]
set_property IOSTANDARD LVCMOS33 [get_ports {data_out[1]}]
set_property IOSTANDARD LVCMOS33 [get_ports {data_out[2]}]
set_property IOSTANDARD LVCMOS33 [get_ports {data_out[3]}]
set_property IOSTANDARD LVCMOS33 [get_ports {data_out[4]}]
set_property IOSTANDARD LVCMOS33 [get_ports {data_out[5]}]
set_property IOSTANDARD LVCMOS33 [get_ports {data_out[6]}]
set_property IOSTANDARD LVCMOS33 [get_ports {data_out[7]}]

# FIFO status outputs
set_property PACKAGE_PIN M14 [get_ports empty]
set_property PACKAGE_PIN N14 [get_ports full]
set_property IOSTANDARD LVCMOS33 [get_ports {empty full}]

# Experimental configuration-bank assumptions
set_property CFGBVS VCCO [current_design]
set_property CONFIG_VOLTAGE 3.3 [current_design]