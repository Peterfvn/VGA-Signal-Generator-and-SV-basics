module h_counter (
    input  logic clk,
    input  logic rst,
    input  logic tick,               // from pixel_tick
    output logic [9:0] h_count       // 0 to 799, then back to 0
);
    always_ff @(posedge clk) begin
        if (rst) begin
            h_count <= 10'b0;
        end
        else if (tick) begin
            h_count <= (h_count == 10'd799) ? 10'b0 : h_count + 1;
        end
    end
endmodule
