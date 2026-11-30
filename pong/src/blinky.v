// Lab 0: LED counter. Each tick increments a 6-bit count shown on the LEDs.
// LEDs on the Tang Nano 20K are active-low.
module blinky #(
    parameter integer TICK_CYCLES = 13_500_000   // 27 MHz / 13.5M = 2 ticks/sec
) (
    input  wire       clk,
    output wire [5:0] led
);
    localparam integer W = $clog2(TICK_CYCLES);

    reg [W-1:0] cnt     = 0;
    reg [5:0]   led_cnt = 0;

    always @(posedge clk) begin
        if (cnt == TICK_CYCLES - 1) begin
            cnt     <= 0;
            led_cnt <= led_cnt + 6'd1;
        end else begin
            cnt <= cnt + 1'b1;
        end
    end

    assign led = ~led_cnt;
endmodule