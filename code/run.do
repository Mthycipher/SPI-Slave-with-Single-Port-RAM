vlib SPI_project
vlog Ram.v shift_register.v slave.v slave-ram.v spi_ram_tb.v
vsim -voptargs=+acc SPI_project.spi_ram_tb
do wave.do
run -all
#quit -sim