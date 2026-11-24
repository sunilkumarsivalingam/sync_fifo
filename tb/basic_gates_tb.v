module basic_gates_tb;

  reg A, B;
  wire and_Y, or_Y, not_Y, xor_Y, xnor_Y;
  
  basic_gates DUT (
  .A(A),
  .B(B),
  .and_Y(and_Y),
  .or_Y(or_Y),
  .not_Y(not_Y),
  .xor_Y(xor_Y),
  .xnor_Y(xnor_Y)
  );
  
  initial begin
  
    $dumpfile("basic_gates.vcd");
    $dumpvars(0, basic_gates_tb);
    
    $monitor("time = %0t | A = %b B = %b | AND = %b | OR = %b | NOT = %b | XOR = %b | XNOR = %b", $time, A, B, and_Y, or_Y, not_Y, xor_Y, xnor_Y);
    
    #0;    A = 1'b0; B = 1'b0;
    #10;   A = 1'b0; B = 1'b1;
    #10;   A = 1'b1; B = 1'b0;
    #10;   A = 1'b1; B = 1'b1;
    #10;  $finish;
  end
  
endmodule