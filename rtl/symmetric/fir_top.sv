module fir_top #(
    parameter N_TAPS = 23,
    parameter COEFF_WIDTH = 16,
    parameter DATA_WIDTH = 16
)(
    input clk,
    input rst,
    input in_valid,
    input signed [DATA_WIDTH-1:0] din,
    input [N_TAPS*COEFF_WIDTH-1:0] h,
    output signed [DATA_WIDTH-1:0] y,
    output reg out_valid
);
    wire signed [36:0] acc;
    wire [N_TAPS*DATA_WIDTH-1:0] d;

    delay_line #(.DATA_WIDTH(DATA_WIDTH), .N_TAPS(N_TAPS)) udelayline
        (.clk(clk), .rst(rst), .in_valid(in_valid), .din(din), .d(d));
    mac_sym #(.DATA_WIDTH(DATA_WIDTH), .N_TAPS(N_TAPS), .COEFF_WIDTH(COEFF_WIDTH)) umac
        (.d(d), .h(h), .acc(acc));
    round_sat uroundsat(.acc(acc), .y(y));

    always @(posedge clk) begin
        if (rst || !in_valid)
            out_valid <= 0;
        else
            out_valid <= 1;
    end
endmodule
