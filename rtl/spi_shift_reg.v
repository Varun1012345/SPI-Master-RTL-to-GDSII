// spi_shift_reg.v
// 8-bit shift register for the SPI data path.
// On 'load', parallel-loads tx_data; the first MOSI bit is then on mosi_bit_out.
// On 'sample', captures MISO into a 1-bit holding flop (miso_q).
// On 'shift', shifts left (MSB-first) or right (LSB-first), moving the next
// MOSI bit out and the held MISO bit in.
// 'sample' and 'shift' come from opposite SCLK edges (see spi_ctrl_fsm.v), so
// MISO is sampled on one edge and MOSI changes on the other.
// After the 8th shift, rx_data holds the received byte.

module spi_shift_reg (
    input  wire       clk,
    input  wire       rst_n,
    input  wire       load,          // parallel load tx_data into shreg
    input  wire       sample,        // capture miso_bit_in into miso_q
    input  wire       shift,         // shift by one bit
    input  wire       lsb_first,     // 0 = MSB first, 1 = LSB first
    input  wire [7:0] tx_data,       // byte to transmit
    input  wire       miso_bit_in,   // incoming bit from slave
    output wire       mosi_bit_out,  // current outgoing bit
    output wire [7:0] rx_data        // shift register contents
);

    reg [7:0] shreg;
    reg       miso_q;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            miso_q <= 1'b0;
        else if (sample)
            miso_q <= miso_bit_in;
    end

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            shreg <= 8'h00;
        end else if (load) begin
            shreg <= tx_data;
        end else if (shift) begin
            if (lsb_first)
                shreg <= {miso_q, shreg[7:1]};   // shift right, capture at MSB
            else
                shreg <= {shreg[6:0], miso_q};   // shift left, capture at LSB
        end
    end

    // Outgoing bit: MSB for MSB-first, LSB for LSB-first
    assign mosi_bit_out = lsb_first ? shreg[0] : shreg[7];
    assign rx_data      = shreg;

endmodule
