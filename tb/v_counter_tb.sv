`timescale 1ns/1ps              // "#1" means 1 ns

module v_counter_tb;
    logic clk = 0;
    logic rst = 1;              // start in reset
    logic tick;
    logic [9:0] h_count;
    logic [9:0] v_count;

    // place one h_counter "chip" and wire up its pins
    h_counter dut (.clk(clk), .rst(rst), .tick(tick), .h_count(h_count));
    pixel_tick dut2 (.clk(clk), .rst(rst), .tick(tick));
    v_counter dut3 (.clk(clk), .rst(rst), .h_count(h_count), .tick(tick), .v_count(v_count));

    always #5 clk = ~clk;       // flip every 5 ns

    initial begin               // runs once, top to bottom
        $dumpfile("v_counter.vcd");     // record waveforms here
        $dumpvars(0, v_counter_tb);

        #20 rst = 0;            // release reset at 20 ns
        #100000 $finish;           // stop 100000 ns later
    end
endmodule
