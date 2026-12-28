`timescale 1ns/1ps              // "#1" means 1 ns

module pixel_tick_tb;
    logic clk = 0;
    logic rst = 1;              // start in reset
    logic tick;

    // place one pixel_tick "chip" and wire up its pins
    pixel_tick dut (.clk(clk), .rst(rst), .tick(tick));

    always #5 clk = ~clk;       // flip every 5 ns

    initial begin               // runs once, top to bottom
        $dumpfile("pixel_tick.vcd");     // record waveforms here
        $dumpvars(0, pixel_tick_tb);

        #20 rst = 0;            // release reset at 20 ns
        #200 $finish;           // stop 200 ns later
    end
endmodule