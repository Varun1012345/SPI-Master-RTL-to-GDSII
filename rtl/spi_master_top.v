// Top-level SPI master: integrates clock divider, shift register,
// and control FSM.
// Supports configurable CPOL, CPHA, bit order, and clock division.
// ENABLE prevents new transfers while allowing active transfers to finish.
// rx_data holds the byte received in the last completed transfer.

module spi_master_top (
    input  wire       clk,
    input  wire       rst_n,

    input  wire       start,       // pulse to begin a transfer
    input  wire [7:0] tx_data,     // byte to send
    input  wire [7:0] clkdiv_val,  // clock divider setting
    input  wire       cpol,
    input  wire       cpha,
    input  wire       lsb_first,
    input wire        enable,
    output wire       sclk,
    output wire       ss_n,
    output wire       mosi,
    input  wire       miso,

    output wire [7:0] rx_data,
    output wire       busy,
    output wire       done
);

    wire sclk_en;
    wire load, sample, shift, rx_latch;
    wire [7:0] shreg_data;
    reg  [7:0] rx_hold;

    spi_clkdiv u_clkdiv (
        .clk     (clk),
        .rst_n   (rst_n),
        .enable  (busy),        // divider only runs during a transfer
        .div     (clkdiv_val),
        .sclk_en (sclk_en)
    );

    spi_ctrl_fsm u_fsm (
        .clk      (clk),
        .rst_n    (rst_n),
        .start(start && enable),
        .sclk_en  (sclk_en),
        .cpol     (cpol),
        .cpha     (cpha),
        .load     (load),
        .sample   (sample),
        .shift    (shift),
        .rx_latch (rx_latch),
        .sclk     (sclk),
        .ss_n     (ss_n),
        .busy     (busy),
        .done     (done)
    );

    spi_shift_reg u_shreg (
        .clk          (clk),
        .rst_n        (rst_n),
        .load         (load),
        .sample       (sample),
        .shift        (shift),
        .lsb_first    (lsb_first),
        .tx_data      (tx_data),
        .miso_bit_in  (miso),
        .mosi_bit_out (mosi),
        .rx_data      (shreg_data)
    );

    // RX holding register: copied once the 8th bit is in, so RX_DATA keeps
    // the last received byte instead of showing the shift register while
    // the next transfer is loading and shifting.
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            rx_hold <= 8'h00;
        else if (rx_latch)
            rx_hold <= shreg_data;
    end

    assign rx_data = rx_hold;

endmodule
