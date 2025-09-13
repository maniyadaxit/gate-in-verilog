`timescale 1ns/1ps

// NAND Gate using NOR
module nand_using_nor(
    input a,
    input b,
    output y
);
    wire a_inv, b_inv, and_out;

    // Step 1: Inputs invert (NOR as NOT)
    nor nor1(a_inv, a, a);
    nor nor2(b_inv, b, b);

    // Step 2: AND using NOR
    nor nor3(and_out, a_inv, b_inv);

    // Step 3: NAND = invert AND (NOR as NOT)
    nor nor4(y, and_out, and_out);

endmodule

// Testbench
module tb_nand_using_nor;
    reg a, b;
    wire y;

    nand_using_nor dut (
        .a(a),
        .b(b),
        .y(y)
    );

    initial begin
        $dumpfile("nand_using_nor.vcd");
        $dumpvars(0, tb_nand_using_nor);

        a = 0; b = 0; #10;
        a = 0; b = 1; #10;
        a = 1; b = 0; #10;
        a = 1; b = 1; #10;

        $display("Test Complete");
        $finish;
    end
endmodule
