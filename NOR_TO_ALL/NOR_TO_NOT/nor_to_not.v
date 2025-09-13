`timescale 1ns/1ps

// NOT Gate using NOR
module not_using_nor(
    input a,
    output y
);
    nor nor1(y, a, a); // Input ko NOR me dal ke invert karo
endmodule

// Testbench
module tb_not_using_nor;
    reg a;
    wire y;

    not_using_nor dut (
        .a(a),
        .y(y)
    );

    initial begin
        $dumpfile("not_using_nor.vcd");
        $dumpvars(0, tb_not_using_nor);

        a = 0; #10;
        a = 1; #10;

        $display("Test Complete");
        $finish;
    end
endmodule
