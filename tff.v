module tff(
    input T,
    input clk,
    output reg Q,
    output NotQ
);

    initial begin
        Q = 1'b0;
    end
    
    always @(posedge clk) begin
        if (T == 1)
            // toggle
            Q <= ~Q;
        else    
            // hold
            Q <= Q;
        end
    
    assign NotQ = ~Q;
endmodule