module mac_sym #(
    parameter N_TAPS = 23,
    parameter COEFF_WIDTH = 16,
    parameter DATA_WIDTH = 16
)(
    input [N_TAPS*DATA_WIDTH-1:0] d,
    input [N_TAPS*COEFF_WIDTH-1:0] h,
    output reg signed [36:0] acc
);
localparam HALF = (N_TAPS-1)/2;       

reg signed [DATA_WIDTH:0] pre;

    integer i;
    always @(*) begin
    acc = 0;
    for (i = 0; i < HALF; i = i + 1) begin
        pre = $signed(d[i*DATA_WIDTH +: DATA_WIDTH])
            + $signed(d[(N_TAPS-1-i)*DATA_WIDTH +: DATA_WIDTH]);
        acc = acc + pre * $signed(h[i*COEFF_WIDTH +: COEFF_WIDTH]);
    end
    pre = $signed(d[HALF*DATA_WIDTH +: DATA_WIDTH]);   
    acc = acc + pre * $signed(h[HALF*COEFF_WIDTH +: COEFF_WIDTH]);
end
endmodule
