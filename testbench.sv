// Testbench


module alu_8_bit_tb;
  logic [7:0] a;
  logic [7:0] b;
  logic [2:0] sel;
  logic [7:0] result;
  logic [7:0] expected;
  integer pass_count = 0;
  integer fail_count = 0;


  alu_8_bit dut(
    .a(a),
    .b(b),
    .sel(sel),
    .result(result)
  );
  
  initial begin
    $dumpfile("alu_8_bit.vcd");
    $dumpvars(0, alu_8_bit_tb);
  end


  function automatic logic [7:0] reference_model(
    input logic [7:0] x,
    input logic [7:0] y,
    input logic [2:0] op
  );

    begin
      case(op)
        3'b000: reference_model = x + y;
        3'b001: reference_model = x - y;
        3'b010: reference_model = x & y;
        3'b011: reference_model = x | y;
        3'b100: reference_model = x ^ y;
        3'b101: reference_model = x << 1;
        3'b110: reference_model = x >> 1;
        3'b111: reference_model = ~x;
        default: reference_model = 8'b0;
      endcase
    end

  endfunction


  task automatic check_alu(
    input logic [7:0] test_a,
    input logic [7:0] test_b,
    input logic [2:0] test_sel
  );

    begin
      a = test_a;
      b = test_b;
      sel = test_sel;

      #10;

      expected = reference_model(a, b, sel);

      if (result === expected) begin
        $display("PASS: A=%h B=%h SEL=%b EXPECTED=%h ACTUAL=%h",
                  a, b, sel, expected, result);
        pass_count++;
      end
      else begin
        $display("FAIL: A=%h B=%h SEL=%b EXPECTED=%h ACTUAL=%h",
                  a, b, sel, expected, result);
        fail_count++;
      end

    end

  endtask


  initial begin

    $display("DIRECTED TESTING");

    check_alu(8'd20, 8'd10, 3'b000);  
    check_alu(8'd20, 8'd10, 3'b001);  
    check_alu(8'b00000001, 8'b00000011, 3'b010); 
    check_alu(8'b00000001, 8'b00000011, 3'b011); 
    check_alu(8'b00000001, 8'b00000011, 3'b100); 
    check_alu(8'd8, 8'd0, 3'b101);    
    check_alu(8'd8, 8'd0, 3'b110);    
    check_alu(8'b10101010, 8'd0, 3'b111);



    $display("RANDOMIZED TESTING");

    repeat(10) begin
      check_alu(
        $urandom_range(0,255),
        $urandom_range(0,255),
        $urandom_range(0,7)
      );
    end

    
    $display("TEST SUMMARY");


    $display("Total Tests : %0d", pass_count + fail_count);
    $display("Passed      : %0d", pass_count);
    $display("Failed      : %0d", fail_count);

    if (fail_count == 0)
      $display("FINAL STATUS: ALL TESTS PASSED");
    else
      $display("FINAL STATUS: TESTS FAILED");

    $finish;

  end

endmodule

