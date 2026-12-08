module delay_line #(
    parameter DATA_WIDTH = 16,
    parameter N_TAPS = 23
)(
    input clk,
    input rst,
    input in_valid,
    input signed [DATA_WIDTH-1:0] din,
    output reg [N_TAPS*DATA_WIDTH-1:0] d  
);
    integer i;
    always @(posedge clk) begin
        if (rst)
            d <= 0;
        else if (in_valid) begin
            d[0 +: DATA_WIDTH] <= din;
            for (i = 1; i < N_TAPS; i = i + 1)
                d[i*DATA_WIDTH +: DATA_WIDTH] <= d[(i-1)*DATA_WIDTH +: DATA_WIDTH];
        end
    end
endmodule
