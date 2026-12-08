// spi_ctrl_fsm.v
// Sequences an 8-bit SPI transfer using sclk_en pulses from spi_clkdiv.
// Supports all 4 SPI modes via CPOL/CPHA.
//
// Each bit period has two SCLK edges:
//   leading edge  (L): idle -> active level, entering EDGE1
//   trailing edge (T): active -> idle level, entering EDGE2
// sclk is decoded from the state register, so an SCLK edge happens on the
// same clk edge where the state changes. Anything registered on that clk
// edge therefore lines up with the SCLK edge.
//
// Per SPI convention, data is driven on one edge and sampled on the other:
//   CPHA=0: sample MISO on L, drive the next MOSI bit on T
//           (bit 0 is already on MOSI after LOAD, before the first L)
//   CPHA=1: drive the next MOSI bit on L, sample MISO on T
//           (bit 0 is already on MOSI after LOAD; the first L needs no shift)
//
// 'sample' captures MISO into a 1-bit holding flop in spi_shift_reg and
// 'shift' moves the shift register by one bit (new MOSI bit out, held MISO
// bit in). Keeping them on opposite SCLK edges means MOSI never changes on
// the edge where the slave samples it.
//
// Bug fixed (Dec 2026): the earlier version shifted MOSI and captured MISO
// together on the edge the slave samples on, so MOSI changed exactly on the
// slave's sampling edge (a drive/sample race).

module spi_ctrl_fsm (
    input  wire       clk,
    input  wire       rst_n,
    input  wire       start,       // pulse: begin a transfer
    input  wire       sclk_en,     // pulse from clkdiv: time to advance
    input  wire       cpol,        // clock polarity
    input  wire       cpha,        // clock phase
    output reg        load,        // to shift_reg: parallel load
    output reg        sample,      // to shift_reg: capture MISO
    output reg        shift,       // to shift_reg: shift one bit
    output reg        rx_latch,    // to top: copy received byte to RX holding register
    output reg        sclk,        // SPI clock output
    output reg        ss_n,        // slave select (active low)
    output reg        busy,
    output reg        done         // 1-cycle pulse when transfer completes
);

    localparam IDLE      = 3'd0,
               LOAD      = 3'd1,
               SS_SETUP  = 3'd2,
               EDGE2     = 3'd3,   // after the trailing edge of the current bit
               EDGE1     = 3'd4,   // after the leading edge of the current bit
               SS_HOLD   = 3'd5,
               DONE_ST   = 3'd6;

    reg [2:0] state, next_state;
    reg [3:0] bit_count;   // index of the current bit, 0..7

    // ---- state register ----
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            state <= IDLE;
        else
            state <= next_state;
    end

    // ---- next-state logic ----
    always @(*) begin
        next_state = state;
        case (state)
            IDLE:      next_state = start ? LOAD : IDLE;
            LOAD:      next_state = SS_SETUP;
            SS_SETUP:  next_state = sclk_en ? EDGE1 : SS_SETUP; // wait one clkdiv tick before first edge
            EDGE1:     next_state = sclk_en ? EDGE2 : EDGE1;
            EDGE2:     next_state = sclk_en ? ((bit_count == 4'd7) ? SS_HOLD : EDGE1) : EDGE2;
            SS_HOLD:   next_state = sclk_en ? DONE_ST : SS_HOLD;
            DONE_ST:   next_state = IDLE;
            default:   next_state = IDLE;
        endcase
    end

    // ---- bit counter ----
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            bit_count <= 4'd0;
        else if (state == LOAD)
            bit_count <= 4'd0;
        else if (state == EDGE2 && sclk_en)
            bit_count <= bit_count + 4'd1;   // one full bit period = EDGE1 + EDGE2
    end

    // SCLK edges, as clk-cycle events (true on the cycle whose clk edge moves SCLK)
    wire lead_edge  = sclk_en && ((state == SS_SETUP) ||
                                  (state == EDGE2 && bit_count != 4'd7));
    wire trail_edge = sclk_en &&  (state == EDGE1);
    // End of the last bit: no SCLK edge, but CPHA=1 still has one held bit to shift in
    wire last_bit_end = sclk_en && (state == EDGE2) && (bit_count == 4'd7);

    // ---- output logic (generalized for all 4 modes) ----
    always @(*) begin
        load     = (state == LOAD);
        busy     = (state != IDLE);
        done     = (state == DONE_ST);
        rx_latch = (state == SS_HOLD);
        ss_n     = (state == IDLE || state == LOAD || state == DONE_ST) ? 1'b1 : 1'b0;

        if (!cpha) begin
            sample = lead_edge;
            shift  = trail_edge;
        end else begin
            sample = trail_edge;
            // shift on every leading edge after the first, plus once at the end
            shift  = (lead_edge && state == EDGE2) || last_bit_end;
        end

        case (state)
            EDGE1:   sclk = ~cpol;   // active level
            default: sclk = cpol;    // idle level = CPOL (EDGE2, setup, hold, idle)
        endcase
    end

endmodule
