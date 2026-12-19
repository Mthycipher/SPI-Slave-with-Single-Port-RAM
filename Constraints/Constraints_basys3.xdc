## Clock signal (W5)
set_property -dict { PACKAGE_PIN W5   IOSTANDARD LVCMOS33 } [get_ports clk]
create_clock -add -name sys_clk_pin -period 10.00 -waveform {0 5} [get_ports clk]

## Switches
# Map rst_n to SW0
set_property -dict { PACKAGE_PIN V17   IOSTANDARD LVCMOS33 } [get_ports rst_n]
# Map MOSI to SW1
set_property -dict { PACKAGE_PIN V16   IOSTANDARD LVCMOS33 } [get_ports MOSI]
# Map SS_n to SW2
set_property -dict { PACKAGE_PIN W16   IOSTANDARD LVCMOS33 } [get_ports SS_n]

## LEDs
# Map MISO to LED0
set_property -dict { PACKAGE_PIN U16   IOSTANDARD LVCMOS33 } [get_ports MISO]

## Configuration options (Required for Basys3)
set_property CONFIG_VOLTAGE 3.3 [current_design]
set_property CFGBVS VCCO [current_design]