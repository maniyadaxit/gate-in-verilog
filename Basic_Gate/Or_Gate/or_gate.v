`timescale 1ns/1ps

// OR Gate Module
module or_gate(
    input a,        // पहला इनपुट
    input b,        // दूसरा इनपुट
    output y        // आउटपुट
);
    assign y = a | b;   // OR ऑपरेशन
endmodule

// Testbench
module tb_or_gate;
    reg a;
    reg b;
    wire y;

    // DUT (Device Under Test) को Instantiate करना
    or_gate dut (
        .a(a),
        .b(b),
        .y(y)
    );

    initial begin
        // वेवफॉर्म देखने के लिए
        $dumpfile("or_gate.vcd");  // GTKWave में देखने के लिए
        $dumpvars(0, tb_or_gate);

        // टेस्ट केस
        a = 0; b = 0; #10;
        a = 0; b = 1; #10;
        a = 1; b = 0; #10;
        a = 1; b = 1; #10;

        $display("Test Complete");
        $finish;
    end
endmodule
