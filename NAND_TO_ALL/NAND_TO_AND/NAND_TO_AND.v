`timescale 1ns/1ps

// AND Gate using NAND
module and_using_nand(
    input a,
    input b,
    output y
);
    wire nand_out;

    // पहला NAND
    nand nand1(nand_out, a, b);

    // दूसरा NAND as NOT
    nand nand2(y, nand_out, nand_out);

endmodule

// Testbench
module tb_and_using_nand;
    reg a, b;
    wire y;

    and_using_nand dut (
        .a(a),
        .b(b),
        .y(y)
    );

    initial begin
        $dumpfile("and_using_nand.vcd");
        $dumpvars(0, tb_and_using_nand);

        a = 0; b = 0; #10;
        a = 0; b = 1; #10;
        a = 1; b = 0; #10;
        a = 1; b = 1; #10;

        $display("Test Complete");
        $finish;
    end
endmodule
