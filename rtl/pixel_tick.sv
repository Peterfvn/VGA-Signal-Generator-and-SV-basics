module pixel_tick (
    input  logic clk,    // 100 MHz
    input  logic rst,    // when 1, counter goes to 0
    output logic tick    // high for one cycle out of every four
);
    // 1. declare a 2-bit counter
    logic [1:0] counter;
    // 2. always_ff block: reset it, otherwise count up
    always_ff @(posedge clk) begin
        if (rst)
            counter <= 2'b00;
        else
            counter <= counter + 1;
    end
    // 3. assign tick
    assign tick = (counter == 2'b11);
endmodule