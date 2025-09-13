`timescale 1ns/1ps

// Full Adder Module
module full_adder(
    input a,
    input b,
    input cin,
    output sum,
    output cout
);
    assign sum = a ^ b ^ cin;                              // Sum
    assign cout = (a & b) | (b & cin) | (a & cin);        // Carry out
endmodule

// Testbench
module tb_full_adder;
    reg a, b, cin;
    wire sum, cout;

    // Instantiate Full Adder
    full_adder FA(.a(a), .b(b), .cin(cin), .sum(sum), .cout(cout));

    initial begin
        $dumpfile("full_adder.vcd");
        $dumpvars(0, tb_full_adder);

        // Test all 8 input combinations
        a = 0; b = 0; cin = 0; #10;
        a = 0; b = 0; cin = 1; #10;
        a = 0; b = 1; cin = 0; #10;
        a = 0; b = 1; cin = 1; #10;
        a = 1; b = 0; cin = 0; #10;
        a = 1; b = 0; cin = 1; #10;
        a = 1; b = 1; cin = 0; #10;
        a = 1; b = 1; cin = 1; #10;

        $display("Full Adder Test Complete");
        $finish;
    end
endmodule
