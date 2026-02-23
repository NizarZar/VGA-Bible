module vga_controller(
    input wire clk, // 100 MHz (the fpga clock)
    input wire reset,
    output logic video_on,
    output logic hsync,
    output logic vsync,
    output logic p_tick,
    output logic [9:0] x,
    output logic [9:0] y
);

    // total horizontal length
    parameter H_display = 640; // horizontal display
    parameter H_fp = 48; // front porch
    parameter H_bp = 16; // back porch
    parameter H_retrace = 96;
    parameter H_max = H_display+H_fp+H_bp+H_retrace-1;

    // total vertical length
    parameter V_display = 480;
    parameter V_fp = 10;
    parameter V_bp = 33;
    parameter V_retrace = 2;
    parameter V_max = V_display+V_fp+V_bp+V_retrace-1;

    // generating a 25 MHz clock for the VGA (100/25 = 4. halfperiod is 2 cycles. so target is 1 (n-1))
    logic [1:0] clk_counter_25 = 0;
    logic clk_25MHz_reg = 0;
    wire clk_25MHz;

    always_ff @(posedge clk) begin
        if(clk_counter_25 == 2'd1) begin
            clk_counter_25 <= 2'b0;
            clk_25MHz_reg <= ~clk_25MHz_reg;
        end else begin
            clk_counter_25 <= clk_counter_25 + 1;
        end
    end
    assign clk_25MHz = ~clk_25MHz_reg;


    // counter registers, two for each buffering
    logic [9:0] h_count_reg, h_count_next;
    logic [9:0] v_count_reg, v_count_next;

    // output buffers
    logic v_sync_reg, h_sync_reg;
    wire v_sync_next, h_sync_next;

    // register control
    always_ff @(posedge clk_25MHz or posedge reset) begin
        if (reset) begin
            h_count_reg <= 9'b0;
            h_sync_reg <= 0;
            v_count_reg <= 9'b0;
            v_sync_reg <= 0;
        end else begin
            v_count_reg <= v_count_next;
            h_count_reg <= h_count_next;
            v_sync_reg <= v_sync_next;
            h_sync_reg <= h_sync_next;
        end
    end

    // logic for horizontal counter
    
    always_ff @(posedge clk_25MHz or posedge reset) begin
        if(reset) begin
            
        end
    end

    // logic for vertical counter

endmodule