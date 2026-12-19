module slave_ram(clk, rst_n,MOSI, SS_n,MISO);

    input clk, rst_n;
    input MOSI, SS_n;
    output MISO;

    wire rx_valid;
    wire tx_valid;
    wire [9:0]rx_data;
    wire [7:0]tx_data;

    Ram #(.MEM_DEPTH(256),.ADDR_SIZE(8)) ram1 (
    .clk(clk), .rst_n(rst_n),.din(rx_data),.rx_valid(rx_valid),.dout(tx_data),.tx_valid(tx_valid));

    slave slave1 (clk ,rst_n,SS_n,MOSI,MISO,tx_data,rx_data,tx_valid,rx_valid);

    
endmodule