`timescale 1ns/1ps

// NOT Gate Module
module not_gate(
    input a,       // इनपुट
    output y       // आउटपुट
);
    assign y = ~a;   // NOT ऑपरेशन
endmodule

// Testbench
module tb_not_gate;
    reg a;
    wire y;

    // DUT (Device Under Test) को Instantiate करना
    not_gate dut (
        .a(a),
        .y(y)
    );

    initial begin
        // वेवफॉर्म देखने के लिए
        $dumpfile("not_gate.vcd");  // GTKWave में देखने के लिए
        $dumpvars(0, tb_not_gate);

        // टेस्ट केस
        a = 0; #10;
        a = 1; #10;

        $display("Test Complete");
        $finish;
    end
endmodule
