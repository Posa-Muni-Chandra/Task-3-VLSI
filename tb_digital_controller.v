`timescale 1ns/1ps
module tb_digital_controller;
  reg reset, enable, input_a, input_b;
  wire output_y;
  integer errors;
  digital_controller dut(.reset(reset), .enable(enable), .input_a(input_a), .input_b(input_b), .output_y(output_y));
  initial begin
    errors = 0;
    $display("case_id reset enable input_a input_b expected observed result");
    reset=0; enable=0; input_a=0; input_b=0; #10;
    if (output_y !== 1'b0) begin
      $display("T01 0 0 0 0 0 %b FAIL", output_y); errors=errors+1;
    end else begin
      $display("T01 0 0 0 0 0 %b PASS", output_y);
    end
    reset=0; enable=0; input_a=0; input_b=1; #10;
    if (output_y !== 1'b0) begin
      $display("T02 0 0 0 1 0 %b FAIL", output_y); errors=errors+1;
    end else begin
      $display("T02 0 0 0 1 0 %b PASS", output_y);
    end
    reset=0; enable=0; input_a=1; input_b=0; #10;
    if (output_y !== 1'b0) begin
      $display("T03 0 0 1 0 0 %b FAIL", output_y); errors=errors+1;
    end else begin
      $display("T03 0 0 1 0 0 %b PASS", output_y);
    end
    reset=0; enable=0; input_a=1; input_b=1; #10;
    if (output_y !== 1'b0) begin
      $display("T04 0 0 1 1 0 %b FAIL", output_y); errors=errors+1;
    end else begin
      $display("T04 0 0 1 1 0 %b PASS", output_y);
    end
    reset=0; enable=1; input_a=0; input_b=0; #10;
    if (output_y !== 1'b0) begin
      $display("T05 0 1 0 0 0 %b FAIL", output_y); errors=errors+1;
    end else begin
      $display("T05 0 1 0 0 0 %b PASS", output_y);
    end
    reset=0; enable=1; input_a=0; input_b=1; #10;
    if (output_y !== 1'b0) begin
      $display("T06 0 1 0 1 0 %b FAIL", output_y); errors=errors+1;
    end else begin
      $display("T06 0 1 0 1 0 %b PASS", output_y);
    end
    reset=0; enable=1; input_a=1; input_b=0; #10;
    if (output_y !== 1'b0) begin
      $display("T07 0 1 1 0 0 %b FAIL", output_y); errors=errors+1;
    end else begin
      $display("T07 0 1 1 0 0 %b PASS", output_y);
    end
    reset=0; enable=1; input_a=1; input_b=1; #10;
    if (output_y !== 1'b1) begin
      $display("T08 0 1 1 1 1 %b FAIL", output_y); errors=errors+1;
    end else begin
      $display("T08 0 1 1 1 1 %b PASS", output_y);
    end
    reset=1; enable=0; input_a=0; input_b=0; #10;
    if (output_y !== 1'b0) begin
      $display("T09 1 0 0 0 0 %b FAIL", output_y); errors=errors+1;
    end else begin
      $display("T09 1 0 0 0 0 %b PASS", output_y);
    end
    reset=1; enable=0; input_a=0; input_b=1; #10;
    if (output_y !== 1'b0) begin
      $display("T10 1 0 0 1 0 %b FAIL", output_y); errors=errors+1;
    end else begin
      $display("T10 1 0 0 1 0 %b PASS", output_y);
    end
    reset=1; enable=0; input_a=1; input_b=0; #10;
    if (output_y !== 1'b0) begin
      $display("T11 1 0 1 0 0 %b FAIL", output_y); errors=errors+1;
    end else begin
      $display("T11 1 0 1 0 0 %b PASS", output_y);
    end
    reset=1; enable=0; input_a=1; input_b=1; #10;
    if (output_y !== 1'b0) begin
      $display("T12 1 0 1 1 0 %b FAIL", output_y); errors=errors+1;
    end else begin
      $display("T12 1 0 1 1 0 %b PASS", output_y);
    end
    reset=1; enable=1; input_a=0; input_b=0; #10;
    if (output_y !== 1'b0) begin
      $display("T13 1 1 0 0 0 %b FAIL", output_y); errors=errors+1;
    end else begin
      $display("T13 1 1 0 0 0 %b PASS", output_y);
    end
    reset=1; enable=1; input_a=0; input_b=1; #10;
    if (output_y !== 1'b0) begin
      $display("T14 1 1 0 1 0 %b FAIL", output_y); errors=errors+1;
    end else begin
      $display("T14 1 1 0 1 0 %b PASS", output_y);
    end
    reset=1; enable=1; input_a=1; input_b=0; #10;
    if (output_y !== 1'b0) begin
      $display("T15 1 1 1 0 0 %b FAIL", output_y); errors=errors+1;
    end else begin
      $display("T15 1 1 1 0 0 %b PASS", output_y);
    end
    reset=1; enable=1; input_a=1; input_b=1; #10;
    if (output_y !== 1'b0) begin
      $display("T16 1 1 1 1 0 %b FAIL", output_y); errors=errors+1;
    end else begin
      $display("T16 1 1 1 1 0 %b PASS", output_y);
    end
    if (errors == 0) $display("SUMMARY: PASS - all 16 vectors matched");
    else $display("SUMMARY: FAIL - %0d mismatches", errors);
    $finish;
  end
endmodule
