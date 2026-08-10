`timescale 1ns/1ps

module tb_jk_flipflop;

    reg clk;
    reg reset;
    reg J;
    reg K;

    wire Q;
    wire Qbar;

    // Instantiate JK flip-flop
    jk_flipflop uut (
        .clk   (clk),
        .reset (reset),
        .J     (J),
        .K     (K),
        .Q     (Q),
        .Qbar  (Qbar)
    );

    // Clock generation: 10 ns period
    always #5 clk = ~clk;

    initial begin

        // Generate waveform
        $dumpfile("jk_flipflop.vcd");
        $dumpvars(0, tb_jk_flipflop);

        // Initialize signals
        clk   = 1'b0;
        reset = 1'b1;
        J     = 1'b0;
        K     = 1'b0;

        $display("Time\tReset\tJ\tK\tQ\tQbar");

        $monitor("%0t\t%b\t%b\t%b\t%b\t%b",
                 $time, reset, J, K, Q, Qbar);

        // Reset
        #10;
        reset = 1'b0;

        // Hold: J=0, K=0
        #10;
        J = 1'b0;
        K = 1'b0;

        // Set: J=1, K=0
        #10;
        J = 1'b1;
        K = 1'b0;

        // Hold
        #10;
        J = 1'b0;
        K = 1'b0;

        // Reset: J=0, K=1
        #10;
        J = 1'b0;
        K = 1'b1;

        // Hold
        #10;
        J = 1'b0;
        K = 1'b0;

        // Toggle: J=1, K=1
        #10;
        J = 1'b1;
        K = 1'b1;

        // Toggle again
        #10;

        // Hold
        J = 1'b0;
        K = 1'b0;

        #10;

        $finish;
    end

endmodule