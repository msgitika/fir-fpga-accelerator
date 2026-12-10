`timescale 1ns/1ps
module tb23;
  reg clk=0, rst=1, in_valid=0; reg signed [15:0] din=0;
  reg [367:0] h;
  wire signed [15:0] y; wire out_valid;
  integer fi, fo, fh, code, v, i;
  fir_top dut(.clk(clk), .rst(rst), .in_valid(in_valid), .din(din), .h(h), .y(y), .out_valid(out_valid));
  always #5 clk = ~clk;
  always @(negedge clk) if (out_valid) $fdisplay(fo, "%0d", y);
  initial begin
    fh = $fopen("h.txt","r");
    for (i = 0; i < 23; i = i + 1) begin code = $fscanf(fh, "%d", v); h[i*16 +: 16] = v; end
    fi = $fopen("input.txt","r"); fo = $fopen("rtl_out.txt","w");
    repeat(2) @(posedge clk); @(negedge clk); rst = 0;
    code = $fscanf(fi, "%d", v);
    while (code == 1) begin
      in_valid = 1; din = v; @(negedge clk);
      if ($urandom % 4 == 0) begin in_valid = 0; din = $urandom; @(negedge clk); end
      code = $fscanf(fi, "%d", v);
    end
    in_valid = 0; repeat(3) @(negedge clk);
    $fclose(fo); $finish;
  end
endmodule
