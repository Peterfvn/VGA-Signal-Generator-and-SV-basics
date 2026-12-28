`timescale 1ns/1ps              // "#1" means 1 ns

module h_counter_tb;
    logic clk = 0;
    logic rst = 1;              // start in reset
    logic tick;
    logic [9:0] h_count;

    // place one h_counter "chip" and wire up its pins
    h_counter dut (.clk(clk), .rst(rst), .tick(tick), .h_count(h_count));
    pixel_tick dut2 (.clk(clk), .rst(rst), .tick(tick));

    always #5 clk = ~clk;       // flip every 5 ns

    initial begin               // runs once, top to bottom
        $dumpfile("h_counter.vcd");     // record waveforms here
        $dumpvars(0, h_counter_tb);

        #20 rst = 0;            // release reset at 20 ns
        #200 $finish;           // stop 200 ns later
    end
endmodule
