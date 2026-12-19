onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /spi_ram_tb/m1/clk
add wave -noupdate /spi_ram_tb/m1/rst_n
add wave -noupdate /spi_ram_tb/m1/SS_n
add wave -noupdate -divider control
add wave -noupdate /spi_ram_tb/m1/MISO
add wave -noupdate /spi_ram_tb/m1/MOSI
add wave -noupdate /spi_ram_tb/m1/rx_data
add wave -noupdate /spi_ram_tb/m1/rx_valid
add wave -noupdate /spi_ram_tb/m1/tx_data
add wave -noupdate /spi_ram_tb/m1/tx_valid
add wave -noupdate /spi_ram_tb/temp
add wave -noupdate -expand /spi_ram_tb/m1/ram1/mem
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {142 ns} 0}
quietly wave cursor active 1
configure wave -namecolwidth 150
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
WaveRestoreZoom {0 ns} {882 ns}
