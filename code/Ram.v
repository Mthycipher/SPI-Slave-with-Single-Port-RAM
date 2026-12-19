module Ram(clk,rst_n,rx_valid,tx_valid,din,dout);
    parameter MEM_DEPTH =256,ADDR_SIZE=8 ;

    input clk,rst_n,rx_valid;
    input [9:0]din;
    output reg tx_valid;
    output reg [7:0]dout;
    reg [ADDR_SIZE-1:0] mem [MEM_DEPTH-1:0];
    reg [7:0]rd_adderss;
    reg [7:0]wr_adderss;
    always @(posedge clk) begin
        if(~rst_n)begin
            tx_valid<=0;
            dout<=0;
        end
        else if(rx_valid)begin
                tx_valid<=0;
               case(din[9:8])
                    2'b00: wr_adderss<=din[7:0];
                    2'b01: mem[wr_adderss]<=din[7:0];
                    2'b10: rd_adderss<=din[7:0];
                    2'b11: begin
                        dout<=mem[rd_adderss];
                        tx_valid<=1;
                    end
                endcase
            end    
                
            
        end

    
endmodule