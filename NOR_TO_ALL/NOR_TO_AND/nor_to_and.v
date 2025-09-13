`timescale 1ns/1ps

// AND Gate using NOR
module and_using_nor(
    input a,
    input b,
    output y
);
    wire a_inv, b_inv;

    // Step 1: Inputs invert (NOR as NOT)
    nor nor1(a_inv, a, a);
    nor nor2(b_inv, b, b);

    // Step 2: Inverted inputs ko NOR me dal ke AND banao
    nor nor3(y, a_inv, b_inv);

endmodule

// Testbench
module tb_and_using_nor;
    reg a, b;
    wire y;

    and_using_nor dut (
        .a(a),
        .b(b),
        .y(y)
    );

    initial begin
        $dumpfile("and_using_nor.vcd");
        $dumpvars(0, tb_and_using_nor);

        a = 0; b = 0; #10;
        a = 0; b = 1; #10;
        a = 1; b = 0; #10;
        a = 1; b = 1; #10;

        $display("Test Complete");
        $finish;
    end
endmodule
