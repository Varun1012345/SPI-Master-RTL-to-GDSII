// tb_spi_regression.v
// Self-checking regression for spi_master_top against an independent SPI
// slave model. The slave only looks at the SPI pins (sclk, ss_n, mosi) and
// the configured mode, never at DUT internals.
//
// Sweeps: 4 modes (CPOL/CPHA) x MSB/LSB-first x 3 clock dividers x 6 byte
// pairs, then 32 random transfers. For every transfer it checks:
//   - the slave received the master's TX byte (MOSI path)
//   - the master's rx_data equals the slave's TX byte (MISO path)
//   - exactly 16 SCLK edges while ss_n is low
//   - SCLK idles at CPOL when ss_n falls and rises
//   - SCLK half-period = (clkdiv_val + 1) system clocks
//   - MOSI never changes on the edge the slave samples it (setup and hold)
//   - rx_data keeps the previous byte while the next transfer runs
//
// Run (Icarus):
//   iverilog -g2005 -o sim/tb_spi_regression.vvp rtl/spi_clkdiv.v rtl/spi_shift_reg.v \
//       rtl/spi_ctrl_fsm.v rtl/spi_master_top.v tb/tb_spi_regression.v
//   vvp sim/tb_spi_regression.vvp
// Expected last line: REGRESSION PASS

`timescale 1ns/1ps

module tb_spi_regression;

    localparam real CLK_PERIOD = 10.0;

    reg        clk;
    reg        rst_n;
    reg        start;
    reg  [7:0] tx_data;
    reg  [7:0] clkdiv_val;
    reg        cpol, cpha, lsb_first, enable;
    wire       sclk, ss_n, mosi, miso;
    wire [7:0] rx_data;
    wire       busy, done;

    spi_master_top dut (
        .clk        (clk),
        .rst_n      (rst_n),
        .start      (start),
        .tx_data    (tx_data),
        .clkdiv_val (clkdiv_val),
        .cpol       (cpol),
        .cpha       (cpha),
        .lsb_first  (lsb_first),
        .enable     (enable),
        .sclk       (sclk),
        .ss_n       (ss_n),
        .mosi       (mosi),
        .miso       (miso),
        .rx_data    (rx_data),
        .busy       (busy),
        .done       (done)
    );

    initial clk = 1'b0;
    always #(CLK_PERIOD/2) clk = ~clk;

    integer errors;
    integer transfers;

    // ------------------------------------------------------------------
    // SPI slave model
    // ------------------------------------------------------------------
    reg  [7:0] slv_tx;        // byte the slave sends on MISO
    reg  [7:0] slv_rx;        // byte the slave received on MOSI
    reg        miso_r;
    integer    out_idx, in_idx, edges;
    real       last_edge_t, last_sample_t, last_mosi_t;
    reg        leading;

    assign miso = miso_r;

    // bit n of the transfer (n = 0 is sent first)
    function bit_of;
        input [7:0] b;
        input integer n;
        input lsb;
        begin
            bit_of = lsb ? b[n] : b[7-n];
        end
    endfunction

    initial begin
        miso_r        = 1'bz;
        last_edge_t   = -1.0;
        last_sample_t = -1.0;
        last_mosi_t   = -1.0;
    end

    // transfer start
    always @(negedge ss_n) begin
        slv_rx  = 8'h00;
        out_idx = 0;
        in_idx  = 0;
        edges   = 0;
        if (sclk !== cpol) begin
            $display("ERROR @%0t: SCLK=%b not at idle level CPOL=%b when ss_n fell", $time, sclk, cpol);
            errors = errors + 1;
        end
        if (!cpha) begin
            // CPHA=0: first bit must be valid before the first (sampling) edge
            miso_r <= #1 bit_of(slv_tx, 0, lsb_first);
            out_idx = 1;
        end else begin
            // CPHA=1: first bit is driven on the first (leading) edge
            miso_r <= #1 1'bx;
        end
    end

    // transfer end
    always @(posedge ss_n) begin
        if ($time > 0) begin
            if (sclk !== cpol) begin
                $display("ERROR @%0t: SCLK=%b not at idle level CPOL=%b when ss_n rose", $time, sclk, cpol);
                errors = errors + 1;
            end
            miso_r <= #1 1'bz;
        end
    end

    // SCLK edges during a transfer
    always @(sclk) begin
        if (ss_n === 1'b0) begin
            edges = edges + 1;
            if (edges > 1 && ($realtime - last_edge_t) != (clkdiv_val + 1) * CLK_PERIOD) begin
                $display("ERROR @%0t: SCLK half-period %0.1f ns, expected %0.1f ns (div=%0d)",
                         $time, $realtime - last_edge_t, (clkdiv_val + 1) * CLK_PERIOD, clkdiv_val);
                errors = errors + 1;
            end
            last_edge_t = $realtime;
            leading = (sclk !== cpol);

            if (leading == !cpha) begin
                // sampling edge: CPHA=0 -> leading, CPHA=1 -> trailing
                if ($realtime == last_mosi_t) begin
                    $display("ERROR @%0t: MOSI changed on the slave's sampling edge (setup race), mode %0d",
                             $time, {cpol, cpha});
                    errors = errors + 1;
                end
                last_sample_t = $realtime;
                if (in_idx < 8) begin
                    if (lsb_first) slv_rx[in_idx]     = mosi;
                    else           slv_rx[7 - in_idx] = mosi;
                end
                in_idx = in_idx + 1;
            end else begin
                // driving edge: put the next MISO bit out
                if (out_idx < 8)
                    miso_r <= #1 bit_of(slv_tx, out_idx, lsb_first);
                out_idx = out_idx + 1;
            end
        end
    end

    // MOSI hold check
    always @(mosi) begin
        if (ss_n === 1'b0 && $realtime == last_sample_t) begin
            $display("ERROR @%0t: MOSI changed on the slave's sampling edge (hold race), mode %0d",
                     $time, {cpol, cpha});
            errors = errors + 1;
        end
        last_mosi_t = $realtime;
    end

    // ------------------------------------------------------------------
    // Stimulus
    // ------------------------------------------------------------------
    reg [7:0] prev_rx;

    task do_transfer;
        input [7:0] m_tx;
        input [7:0] s_tx;
        begin
            slv_tx = s_tx;
            @(negedge clk);
            tx_data = m_tx;
            start   = 1'b1;
            @(negedge clk);
            start   = 1'b0;

            wait (ss_n === 1'b0);
            #1;
            if (rx_data !== prev_rx) begin
                $display("ERROR @%0t: rx_data changed to 0x%02h during the transfer, expected previous byte 0x%02h",
                         $time, rx_data, prev_rx);
                errors = errors + 1;
            end

            wait (done === 1'b1);
            @(negedge clk);

            if (slv_rx !== m_tx) begin
                $display("ERROR: mode %0d lsb=%0d div=%0d: slave got 0x%02h on MOSI, master sent 0x%02h",
                         {cpol, cpha}, lsb_first, clkdiv_val, slv_rx, m_tx);
                errors = errors + 1;
            end
            if (rx_data !== s_tx) begin
                $display("ERROR: mode %0d lsb=%0d div=%0d: master rx_data 0x%02h, slave sent 0x%02h",
                         {cpol, cpha}, lsb_first, clkdiv_val, rx_data, s_tx);
                errors = errors + 1;
            end
            if (edges != 16) begin
                $display("ERROR: mode %0d lsb=%0d div=%0d: %0d SCLK edges, expected 16",
                         {cpol, cpha}, lsb_first, clkdiv_val, edges);
                errors = errors + 1;
            end
            prev_rx   = s_tx;
            transfers = transfers + 1;
            repeat (3) @(negedge clk);
        end
    endtask

    reg [7:0] m_bytes [0:5];
    reg [7:0] s_bytes [0:5];
    reg [7:0] divs    [0:2];
    integer mode, lsb, d, i, errors_before;

    initial begin
        $dumpfile("tb_spi_regression.vcd");
        $dumpvars(0, tb_spi_regression);

        m_bytes[0] = 8'hA5;  s_bytes[0] = 8'h3C;
        m_bytes[1] = 8'h5A;  s_bytes[1] = 8'hC3;
        m_bytes[2] = 8'h00;  s_bytes[2] = 8'hFF;
        m_bytes[3] = 8'hFF;  s_bytes[3] = 8'h00;
        m_bytes[4] = 8'h01;  s_bytes[4] = 8'h80;
        m_bytes[5] = 8'h80;  s_bytes[5] = 8'h01;
        divs[0] = 8'd0;  divs[1] = 8'd1;  divs[2] = 8'd3;

        errors     = 0;
        transfers  = 0;
        prev_rx    = 8'h00;
        rst_n      = 1'b0;
        start      = 1'b0;
        tx_data    = 8'h00;
        clkdiv_val = 8'd0;
        cpol       = 1'b0;
        cpha       = 1'b0;
        lsb_first  = 1'b0;
        enable     = 1'b1;
        slv_tx     = 8'h00;

        #25 rst_n = 1'b1;
        repeat (2) @(negedge clk);

        for (mode = 0; mode < 4; mode = mode + 1) begin
            errors_before = errors;
            for (lsb = 0; lsb < 2; lsb = lsb + 1) begin
                for (d = 0; d < 3; d = d + 1) begin
                    @(negedge clk);
                    cpol       = mode[1];
                    cpha       = mode[0];
                    lsb_first  = lsb[0];
                    clkdiv_val = divs[d];
                    for (i = 0; i < 6; i = i + 1)
                        do_transfer(m_bytes[i], s_bytes[i]);
                end
            end
            $display("Mode %0d (CPOL=%0d CPHA=%0d): %s", mode, mode[1], mode[0],
                     (errors == errors_before) ? "PASS" : "FAIL");
        end

        // random transfers: random mode, bit order, divider and data
        errors_before = errors;
        for (i = 0; i < 32; i = i + 1) begin
            @(negedge clk);
            cpol       = $random;
            cpha       = $random;
            lsb_first  = $random;
            clkdiv_val = $random & 8'h07;
            do_transfer($random, $random);
        end
        $display("Random (32 transfers): %s", (errors == errors_before) ? "PASS" : "FAIL");

        $display("----------------------------------------------");
        $display("%0d transfers, %0d errors", transfers, errors);
        if (errors == 0)
            $display("REGRESSION PASS");
        else
            $display("REGRESSION FAIL");
        $finish;
    end

    // watchdog
    initial begin
        #5_000_000;
        $display("ERROR: timeout, a transfer never completed");
        $display("REGRESSION FAIL");
        $finish;
    end

endmodule
