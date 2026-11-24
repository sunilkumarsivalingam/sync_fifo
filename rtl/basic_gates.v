module basic_gates(
  input wire A,
  input wire B,
  output wire and_Y,
  output wire or_Y,
  output wire not_Y,
  output wire xor_Y,
  output wire xnor_Y
);

  assign and_Y = A & B;
  assign or_Y = A | B;
  assign not_Y = ~A;
  assign xor_Y = A ^ B;
  assign xnor_Y = ~(A ^ B);

endmodule