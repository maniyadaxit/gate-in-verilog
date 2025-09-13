`timescale 1ns/1ps

// AND Gate Module
module and_gate(
    input a,        
    input b,        
    output y        
);
    assign y = a & b;   
endmodule

// Testbench
module tb_and_gate;
    reg k , g;
    wire f;

    and_gate dut (
        .a(k),
        .b(g),
        .y(f)
    );

    initial begin
        $dumpfile("and_gate.vcd");  
        $dumpvars(0, tb_and_gate);

        
        k = 0; g = 0; #10;
        $display("a = %b | b = %b | c = %b",k,g,f);

        k = 0; g = 1; #10;
        $display("a = %b | b = %b | c = %b",k,g,f);

        k = 1; g = 0; #10;
        $display("a = %b | b = %b | c = %b",k,g,f);

        k = 1; g = 1; #10;
        $display("a = %b | b = %b | c = %b",k,g,f);

        $display("Test Complete");
        $finish;
    end
endmodule
