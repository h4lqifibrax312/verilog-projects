`timescale 1ns/1ps
module tb_prio_enc;
  reg  [7:0] req;
  wire [2:0] idx;
  wire       valid;
  integer v, k, errors;
  reg  [2:0] exp_idx;
  reg        exp_valid;

  prio_enc dut (.req(req), .idx(idx), .valid(valid));

  initial begin
    $dumpfile("prio_enc.vcd");
    $dumpvars(0, tb_prio_enc);
    errors = 0;
    for (v = 0; v < 256; v = v + 1) begin   // 256通りすべて
      req = v;
      #1;
      exp_idx = 0; exp_valid = 0;            // 期待値：1が立っている一番大きいビット
      for (k = 0; k < 8; k = k + 1)
        if (req[k]) begin exp_idx = k; exp_valid = 1; end
      if (idx !== exp_idx || valid !== exp_valid) begin
        $display("FAIL: req=%b -> idx=%0d valid=%b (expected %0d %b)", req, idx, valid, exp_idx, exp_valid);
        errors = errors + 1;
      end
    end
    if (errors == 0) $display("ALL TESTS PASSED (256 patterns)");
    else             $display("TESTS FAILED: %0d errors", errors);
    $finish;
  end
endmodule