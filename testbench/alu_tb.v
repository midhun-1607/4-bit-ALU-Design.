
`timescale 1ns/1ps

module alu_tb;

reg [3:0] A;
reg [3:0] B;
reg [2:0] opcode;
wire [3:0] result;

// Instantiate ALU
alu uut (
    .A(A),
    .B(B),
    .opcode(opcode),
    .result(result)
);

initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0, alu_tb);
    $display("================================");
    $display("       4-BIT ALU TESTBENCH");
    $display("================================");

    // Addition
    A = 8; B = 4; opcode = 3'b000;
    #10;
    $display("Addition       : %d", result);

    // Subtraction
    A = 8; B = 4; opcode = 3'b001;
    #10;
    $display("Subtraction    : %d", result);

    // AND
    A = 8; B = 4; opcode = 3'b010;
    #10;
    $display("AND            : %d", result);

    // OR
    A = 8; B = 4; opcode = 3'b011;
    #10;
    $display("OR             : %d", result);

    // XOR
    A = 8; B = 4; opcode = 3'b100;
    #10;
    $display("XOR            : %d", result);

    // NOT
    A = 8; B = 0; opcode = 3'b101;
    #10;
    $display("NOT            : %d", result);

    $display("================================");
    $display("       TESTING COMPLETED");
    $display("================================");

    $finish;
end

endmodule
