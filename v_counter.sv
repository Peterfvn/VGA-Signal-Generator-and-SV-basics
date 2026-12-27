module v_counter (
    input  logic clk,
    input  logic rst,
    input  logic [9:0] h_count,      // from h_counter
    input  logic tick,               // from pixel_tick
    output logic [9:0] v_count       // 0 to 524, then back to 0 
);
    always_ff @(posedge clk) begin
        if (rst) begin
            v_count <= 10'b0;
        end
        else if (h_count == 10'd799 && tick) begin
            v_count <= (v_count == 10'd524) ? 10'b0 : v_count + 1;
        end
    end
endmodule
