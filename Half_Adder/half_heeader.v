`timescale 1ns/1ps

// Half Adder Module
module half_adder(
    input a,
    input b,
    output sum,
    output carry
);
    assign sum = a ^ b;      // Sum = XOR
    assign carry = a & b;    // Carry = AND
endmodule

// Testbench
module tb_half_adder;
    reg a, b;
    wire sum, carry;

    // Instantiate Half Adder
    half_adder HA(.a(a), .b(b), .sum(sum), .carry(carry));

    initial begin
        $dumpfile("half_adder.vcd");
        $dumpvars(0, tb_half_adder);

        // Test all input combinations
        a = 0; b = 0; #10;
        a = 0; b = 1; #10;
        a = 1; b = 0; #10;
        a = 1; b = 1; #10;

        $display("Half Adder Test Complete");
        $finish;
    end
endmodule
