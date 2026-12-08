module delay_line #( 
	parameter DATA_WIDTH = 16,
	parameter N_TAPS = 23	
	
)(
input clk, 
input rst, 
input in_valid,
input signed [DATA_WIDTH-1:0]din,
output reg signed [DATA_WIDTH-1:0]d [N_TAPS-1:0]
); 
integer i;

always @(posedge clk) begin
if (rst) begin 

for (i = 0; i < N_TAPS; i = i + 1) begin
d[i]<=0;
end

end 

else if (in_valid) begin 

d[0] <= din; 
for (i = 1; i < N_TAPS; i = i + 1) begin
d[i] <= d[i-1];
end

end 

end

endmodule
