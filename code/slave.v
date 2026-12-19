module slave(clk ,rst_n,SS_n,MOSI,MISO,tx_data,rx_data,tx_valid,rx_valid);
    parameter IDLE=3'b000,WRITE=3'b001,CHK_CMD=3'b010,READ_ADD=3'b011,READ_DATA=3'b100 ;
    input clk ,rst_n;
    //master-slave
    input SS_n;
    input MOSI;
    output reg MISO;
    //slave-ram
    input [7:0] tx_data ;
    input tx_valid;
    output [9:0]rx_data ;
    output  rx_valid;
    (* fsm_encoding = "one_hot" *)
    reg [2:0]cs,ns;
    reg read_en;
    reg [3:0]counter;
    //regs for shifter
    wire shift_en;
    assign shift_en = (cs==READ_ADD||cs==READ_DATA||cs==WRITE)?1:0;

    shift_counter s1 (MOSI,clk,rst_n,rx_valid,shift_en,rx_data);   

//next state
    always @ (*) begin
        ns = IDLE; 
        case (cs)
            IDLE:begin
                if(SS_n)
                    ns=IDLE;
                else
                    ns=CHK_CMD;
            end
            CHK_CMD:begin
                 if(SS_n)
                    ns=IDLE;
                else if (~MOSI)
                    ns=WRITE;
                else if (MOSI && read_en==0)
                    ns=READ_ADD;
                else
                    ns=READ_DATA;
            end
            WRITE:begin
                if(SS_n)
                    ns=IDLE;
                else  begin
                        ns=WRITE;
                    end    
            end
            READ_ADD:begin
                if(SS_n)
                    ns=IDLE;
                else begin
                        ns=READ_ADD;
                    end    
            end  

            READ_DATA:begin
                if(SS_n)
                    ns=IDLE;
                else begin
                        ns=READ_DATA;
                    end    
            end  
            
        endcase
    end

//state memory
    always @(posedge clk) begin
        if(~rst_n)begin
            cs<=IDLE;
            read_en <= 0;
            
        end
        else begin
            cs<=ns;
           if (cs == READ_ADD && rx_valid)
                read_en <= 1;
            else if (cs == READ_DATA && rx_valid)
                read_en <= 0;
            
        end

    end

//output
   always @(posedge clk) begin
     if(~rst_n)begin
            
            counter<=0;
           
            MISO <= 0;
        end
        else if (cs==READ_DATA&&tx_valid) begin
                if (counter<8&& SS_n==0) begin

                    MISO<=tx_data[7-counter];

                    if (counter == 7)begin
                        counter <= 0;
                    end
                    else begin
                    counter <= counter + 1;
                    end
            
                end 
                else begin
                    counter<=0;
                end
                
        end
        else begin
            counter <= 0;   
            MISO <= 0;
        end
       

    end
    
endmodule