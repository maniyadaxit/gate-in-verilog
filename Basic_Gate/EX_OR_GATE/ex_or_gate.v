`timescale 1ns/1ps

// XOR Gate Module
module xor_gate(
    input a,        // पहला इनपुट
    input b,        // दूसरा इनपुट
    output y        // आउटपुट
);
    assign y = a ^ b;   // XOR ऑपरेशन
endmodule

// Testbench
module tb_xor_gate;
    reg a;
    reg b;
    wire y;

    // DUT (Device Under Test) को Instantiate करना
    xor_gate dut (
        .a(a),
        .b(b),
        .y(y)
    );

    initial begin
        // वेवफॉर्म देखने के लिए
        $dumpfile("xor_gate.vcd");  // GTKWave में देखने के लिए
        $dumpvars(0, tb_xor_gate);

        // टेस्ट केस
        a = 0; b = 0; #10;
        a = 0; b = 1; #10;
        a = 1; b = 0; #10;
        a = 1; b = 1; #10;

        $display("Test Complete");
        $finish;
    end
endmodule
