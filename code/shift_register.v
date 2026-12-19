module shift_counter(SI,clk,rst_n,done,enable,PO);
    input SI,clk,rst_n,enable;
    output reg [9:0]PO; 
    output reg done; 
    reg [4:0]counter;
    always @(posedge clk) begin
        if (~rst_n) begin
            PO<=0;
            counter<=0;
            done<=0;
        end else begin
            if(enable)begin
                PO <= {PO[8:0], SI};
                if (counter==9) begin
                    done<=1;
                    counter<=0;
                end
                else begin
                    done<=0;
                    counter<=counter+1;
                end
           
            end 
            else begin
                    counter <= 0;   
                    done <= 0;  
                    PO <= 0;    
            end
        end

    end
    
endmodule