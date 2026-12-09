module round_sat (

input signed [36:0]acc, 
output signed [15:0]y

);

localparam signed [37:0] MAX_VAL = 38'sd32767;
localparam signed [37:0] MIN_VAL = -38'sd32768;

wire signed [37:0] rounded;   
wire signed [37:0] shifted;

assign rounded = acc + 16384;
assign shifted = rounded >>> 15;   
assign y = (shifted > MAX_VAL) ? MAX_VAL: 
           (shifted < MIN_VAL) ? MIN_VAL:
           shifted[15:0];

endmodule
