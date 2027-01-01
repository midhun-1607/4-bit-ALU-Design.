
`timescale 1ns/1ps

module alu_tb;

reg [3:0] A, B;
reg [2:0] opcode;
wire [3:0] result;

integer pass_count = 0;
integer fail_count = 0;

alu uut (
    .A(A),
    .B(B),
    .opcode(opcode),
    .result(result)
);

task check_result;
    input [127:0] operation;
    input [3:0] expected;
    begin
        #10;
        if (result === expected) begin
            $display("PASS: %0s | Expected=%0d Actual=%0d",
                     operation, expected, result);
            pass_count = pass_count + 1;
        end
        else begin
            $display("FAIL: %0s | Expected=%0d Actual=%0d",
                     operation, expected, result);
            fail_count = fail_count + 1;
        end
    end
endtask

initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0, alu_tb);

    $display("================================");
    $display("   ALU BOUNDARY VALUE TESTING");
    $display("================================");

    // Addition
    A = 0; B = 0; opcode = 3'b000;
    check_result("Addition 0+0", 0);

    A = 15; B = 1; opcode = 3'b000;
    check_result("Addition 15+1", 0);

    A = 15; B = 15; opcode = 3'b000;
    check_result("Addition 15+15", 14);

    // Subtraction
    A = 15; B = 0; opcode = 3'b001;
    check_result("Subtraction 15-0", 15);

    A = 0; B = 1; opcode = 3'b001;
    check_result("Subtraction 0-1", 15);

    // AND
    A = 15; B = 0; opcode = 3'b010;
    check_result("AND 15&0", 0);

    // OR
    A = 15; B = 0; opcode = 3'b011;
    check_result("OR 15|0", 15);

    // XOR
    A = 15; B = 15; opcode = 3'b100;
    check_result("XOR 15^15", 0);

    // NOT
    A = 0; B = 0; opcode = 3'b101;
    check_result("NOT 0", 15);

    A = 15; B = 0; opcode = 3'b101;
    check_result("NOT 15", 0);

    $display("================================");
    $display("TOTAL PASSED : %0d", pass_count);
    $display("TOTAL FAILED : %0d", fail_count);
    $display("================================");

    if (fail_count == 0)
        $display("FINAL STATUS: ALL TESTS PASSED");
    else
        $display("FINAL STATUS: SOME TESTS FAILED");

    $finish;
end

endmodule
