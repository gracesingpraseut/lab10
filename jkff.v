module jkff(
    input J,
    input K,
    input clk,
    output reg Q,
    output NotQ
);

    initial begin
        Q = 1'b0;
    end
    
    always @(posedge clk) begin
        if (J == 0 && K == 0)
            // hold
            Q <= Q;
        else if (J == 0 && K == 1)
            // reset
            Q <= 0;
        else if (J == 1 && K == 0)
            // set
            Q <= 1;
        else 
            // toggle
            Q <= ~Q;
    end
    
    assign NotQ = ~Q;
    
endmodule