`timescale 1ns/1ps

// OR Gate using NOR
module or_using_nor(
    input a,
    input b,
    output y
);
    wire a_inv, b_inv, temp;

    // Step 1: Inputs invert (NOR as NOT)
    nor nor1(a_inv, a, a);
    nor nor2(b_inv, b, b);

    // Step 2: Inverted inputs ko NOR me dal ke intermediate
    nor nor3(temp, a_inv, b_inv);

    // Step 3: Output ko invert (NOR as NOT)
    nor nor4(y, temp, temp);

endmodule

// Testbench
module tb_or_using_nor;
    reg a, b;
    wire y;

    or_using_nor dut (
        .a(a),
        .b(b),
        .y(y)
    );

    initial begin
        $dumpfile("or_using_nor.vcd");
        $dumpvars(0, tb_or_using_nor);

        a = 0; b = 0; #10;
        a = 0; b = 1; #10;
        a = 1; b = 0; #10;
        a = 1; b = 1; #10;

        $display("Test Complete");
        $finish;
    end
endmodule
