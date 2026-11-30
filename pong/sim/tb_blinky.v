`timescale 1ns/100ps
module tb_blinky;
    reg clk = 0;
    wire [5:0] led;
    integer errors = 0;

    always #18.5 clk = ~clk;   // ~27 MHz

    blinky #(.TICK_CYCLES(4)) dut (.clk(clk), .led(led));

    task check(input [5:0] expected, input [255:0] name);
        begin
            if (led !== expected) begin
                $display("FAIL %0s: led=%b expected=%b", name, led, expected);
                errors = errors + 1;
            end else
                $display("PASS %0s", name);
        end
    endtask

    initial begin
        $dumpfile("tb_blinky.vcd");
        $dumpvars(0, tb_blinky);

        check(~6'd0, "initial");

        repeat (40) @(posedge clk); #1;        // 10 ticks
        check(~6'd10, "after 10 ticks");

        repeat (96) @(posedge clk); #1;        // 24 more ticks = 34 total
        check(~6'd34, "after 34 ticks");

        repeat (120) @(posedge clk); #1;       // 30 more = 64 total, wraps
        check(~6'd0, "wraparound at 64");

        if (errors == 0) $display("ALL TESTS PASSED");
        else             $display("%0d TEST(S) FAILED", errors);
        $finish;
    end
endmodule