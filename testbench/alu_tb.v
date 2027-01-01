
`timescale 1ns/1ps

module alu_tb;

reg [3:0] A;
reg [3:0] B;
reg [2:0] opcode;
wire [3:0] result;

integer pass_count = 0;
integer fail_count = 0;

// Instantiate ALU
alu uut (
    .A(A),
    .B(B),
    .opcode(opcode),
    .result(result)
);

// Self-checking task
task check_result;
    input [3:0] expected;
    input [127:0] operation;
    begin
        #10;
        if (result === expected) begin
            $display("PASS: %0s | Expected=%d Actual=%d",
                     operation, expected, result);
            pass_count = pass_count + 1;
        end
        else begin
            $display("FAIL: %0s | Expected=%d Actual=%d",
                     operation, expected, result);
            fail_count = fail_count + 1;
        end
    end
endtask

initial begin

    $dumpfile("dump.vcd");
    $dumpvars(0, alu_tb);

    $display("================================");
    $display("   4-BIT ALU SELF-CHECKING TEST");
    $display("================================");

    // Addition: 8 + 4 = 12
    A = 8; B = 4; opcode = 3'b000;
    check_result(12, "Addition");

    // Subtraction: 8 - 4 = 4
    A = 8; B = 4; opcode = 3'b001;
    check_result(4, "Subtraction");

    // AND: 1000 & 0100 = 0000
    A = 8; B = 4; opcode = 3'b010;
    check_result(0, "AND");

    // OR: 1000 | 0100 = 1100
    A = 8; B = 4; opcode = 3'b011;
    check_result(12, "OR");

    // XOR: 1000 ^ 0100 = 1100
    A = 8; B = 4; opcode = 3'b100;
    check_result(12, "XOR");

    // NOT: ~1000 = 0111 (4-bit)
    A = 8; B = 0; opcode = 3'b101;
    check_result(7, "NOT");

    $display("================================");
    $display("TOTAL PASSED : %0d", pass_count);
    $display("TOTAL FAILED : %0d", fail_count);
    $display("================================");

    if (fail_count == 0)
        $display("FINAL STATUS: ALL TESTS PASSED");
    else
        $display("FINAL STATUS: TESTS FAILED");

    $finish;
end

endmodule

