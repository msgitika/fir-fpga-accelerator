module mac #(
	parameter N_TAPS =23,
	parameter COEFF_WIDTH = 16, 
	parameter DATA_WIDTH = 16
)(

input signed [DATA_WIDTH-1:0]d [N_TAPS-1:0],
input signed [COEFF_WIDTH-1:0]h [N_TAPS-1:0], 
 
output reg signed [36:0]acc

);
integer i; 

always @(*) begin
    acc = 0;                      
    for (i = 0; i < N_TAPS; i = i + 1)
        acc = acc + (d[i]*h[i]);            
end

endmodule
