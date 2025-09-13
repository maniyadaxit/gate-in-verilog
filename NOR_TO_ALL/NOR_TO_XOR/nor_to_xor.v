`timescale 1ns/1ps

// XOR Gate using NOR
module xor_using_nor(
    input a,
    input b,
    output y
);
    wire a_inv, b_inv, n1, n2, n3;

    // Step 1: Inputs invert (NOR as NOT)
    nor nor1(a_inv, a, a);
    nor nor2(b_inv, b, b);

    // Step 2: Intermediate NOR gates
    nor nor3(n1, a, b_inv);
    nor nor4(n2, a_inv, b);

    // Step 3: Combine intermediates
    nor nor5(n3, n1, n2);

    // Step 4: Invert to get XOR
    nor nor6(y, n3, n3);

endmodule

// Testbench
module tb_xor_using_nor;
    reg a, b;
    wire y;

    xor_using_nor dut (
        .a(a),
        .b(b),
        .y(y)
    );

    initial begin
        $dumpfile("xor_using_nor.vcd");
        $dumpvars(0, tb_xor_using_nor);

        a = 0; b = 0; #10;
        a = 0; b = 1; #10;
        a = 1; b = 0; #10;
        a = 1; b = 1; #10;

        $display("Test Complete");
        $finish;
    end
endmodule
