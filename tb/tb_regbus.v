
`timescale 1ns/1ps

module tb_regbus;

    reg        clk;
    reg        rst_n;
    reg  [7:0] addr;
    reg  [7:0] wdata;
    reg        wr_en;
    reg        rd_en;
    wire [7:0] rdata;

    wire       sclk, mosi;
    wire [3:0] ss_n;
    reg        miso;

    spi_master_regbus_top dut (
        .clk   (clk),
        .rst_n (rst_n),
        .addr  (addr),
        .wdata (wdata),
        .wr_en (wr_en),
        .rd_en (rd_en),
        .rdata (rdata),
        .sclk  (sclk),
        .ss_n  (ss_n),
        .mosi  (mosi),
        .miso  (miso)
    );

    initial clk = 0;
    always #5 clk = ~clk;

    localparam ADDR_CTRL    = 8'h00,
               ADDR_STATUS  = 8'h04,
               ADDR_CLKDIV  = 8'h08,
               ADDR_TX_DATA = 8'h0C,
               ADDR_RX_DATA = 8'h10,
               ADDR_SS_SEL  = 8'h14;

    task reg_write(input [7:0] a, input [7:0] d);
        begin
            @(negedge clk);
            addr  = a;
            wdata = d;
            wr_en = 1;
            @(negedge clk);
            wr_en = 0;
        end
    endtask

    task reg_read(input [7:0] a, output [7:0] d);
        begin
            @(negedge clk);
            addr  = a;
            rd_en = 1;
            #1;
            d = rdata;
            @(negedge clk);
            rd_en = 0;
        end
    endtask

    reg [7:0] status_val;
    reg [7:0] rx_val;
    integer timeout;

    initial begin
        $dumpfile("tb_regbus.vcd");
        $dumpvars(0, tb_regbus);

        rst_n = 0;
        addr  = 0;
        wdata = 0;
        wr_en = 0;
        rd_en = 0;
        miso  = 0;

        #20 rst_n = 1;
        #10;

        // ------------------------------------------------
        // TEST 0: TX_EMPTY while idle
        // ------------------------------------------------

        reg_read(ADDR_STATUS, status_val);

        if (status_val[2] && !status_val[0])
            $display("TX_EMPTY PASS: idle state reports TX_EMPTY=1");
        else
            $display("TX_EMPTY FAIL: idle status = 0x%0h", status_val);

        // ------------------------------------------------
        // TEST 1: Normal register-bus transfer
        // ------------------------------------------------

        reg_write(ADDR_CTRL, 8'b0000_0001);
        $display("REGBUS: wrote CTRL = 0x01 (ENABLE=1)");

        reg_write(ADDR_CLKDIV, 8'd2);
        $display("REGBUS: wrote CLKDIV = 2");

        reg_write(ADDR_TX_DATA, 8'hA5);
        $display("REGBUS: wrote TX_DATA = 0xA5");

        // Wait until BUSY becomes 1 and check TX_EMPTY
        timeout = 0;
        status_val = 8'h00;

        while (!status_val[0] && timeout < 50) begin
            reg_read(ADDR_STATUS, status_val);
            timeout = timeout + 1;
        end

        if (status_val[0] && !status_val[2])
            $display("TX_EMPTY PASS: active transfer reports TX_EMPTY=0");
        else
            $display("TX_EMPTY FAIL: active status = 0x%0h", status_val);

        // Wait for transfer completion
        timeout = 0;
        status_val = 8'h00;

        while (!status_val[1] && timeout < 200) begin
            reg_read(ADDR_STATUS, status_val);
            timeout = timeout + 1;
        end

        if (status_val[1])
            $display("REGBUS PASS: STATUS.DONE set after %0d polls", timeout);
        else
            $display("REGBUS FAIL: STATUS.DONE never set");

        reg_read(ADDR_RX_DATA, rx_val);
        $display("REGBUS INFO: RX_DATA = 0x%0h", rx_val);

        // ------------------------------------------------
        // TEST 2: DONE clear
        // ------------------------------------------------

        reg_write(ADDR_STATUS, 8'b0000_0010);
        reg_read(ADDR_STATUS, status_val);

        if (!status_val[1])
            $display("REGBUS PASS: STATUS.DONE cleared");
        else
            $display("REGBUS FAIL: STATUS.DONE did not clear");

        // ------------------------------------------------
        // TEST 3: CTRL register readback
        // ------------------------------------------------

        reg_read(ADDR_CTRL, status_val);

        if (status_val == 8'b0000_0001)
            $display("REGBUS PASS: CTRL readback matches 0x01");
        else
            $display("REGBUS FAIL: CTRL readback = 0x%0h", status_val);

        // ------------------------------------------------
        // TEST 4: ENABLE=0 blocks a new transfer
        // ------------------------------------------------

        reg_write(ADDR_CTRL, 8'b0000_0000);
        reg_write(ADDR_STATUS, 8'b0000_0010);
        reg_write(ADDR_TX_DATA, 8'hFF);

        #100;
        reg_read(ADDR_STATUS, status_val);

        if (!status_val[1] && !status_val[0])
            $display("ENABLE-GATE PASS: no transfer while ENABLE=0");
        else
            $display("ENABLE-GATE FAIL: unexpected status = 0x%0h", status_val);

        // ------------------------------------------------
        // TEST 5: Transfer after re-enabling
        // ------------------------------------------------

        reg_write(ADDR_CTRL, 8'b0000_0001);
        reg_write(ADDR_TX_DATA, 8'h3C);

        timeout = 0;
        status_val = 8'h00;

        while (!status_val[1] && timeout < 200) begin
            reg_read(ADDR_STATUS, status_val);
            timeout = timeout + 1;
        end

        if (status_val[1])
            $display("ENABLE-GATE PASS: transfer completed after re-enabling");
        else
            $display("ENABLE-GATE FAIL: transfer did not complete");

        // ------------------------------------------------
        // TEST 6: Active transfer completes after ENABLE=0
        // ------------------------------------------------

        reg_write(ADDR_STATUS, 8'b0000_0010);
        reg_write(ADDR_CTRL, 8'b0000_0001);
        reg_write(ADDR_TX_DATA, 8'hC3);

        timeout = 0;
        status_val = 8'h00;

        while (!status_val[0] && timeout < 50) begin
            reg_read(ADDR_STATUS, status_val);
            timeout = timeout + 1;
        end

        if (status_val[0]) begin
            $display("ENABLE-GATE INFO: transfer active; clearing ENABLE");

            reg_write(ADDR_CTRL, 8'b0000_0000);

            timeout = 0;
            status_val = 8'h00;

            while (!status_val[1] && timeout < 200) begin
                reg_read(ADDR_STATUS, status_val);
                timeout = timeout + 1;
            end

            if (status_val[1])
                $display("ENABLE-GATE PASS: active transfer completed after ENABLE=0");
            else
                $display("ENABLE-GATE FAIL: active transfer did not complete");
        end else begin
            $display("ENABLE-GATE FAIL: transfer never became active");
        end

        // ------------------------------------------------
        // TEST 7: Slave-select decoding
        // ------------------------------------------------

        reg_write(ADDR_STATUS, 8'b0000_0010);
        reg_write(ADDR_CTRL, 8'b0000_0001);
        reg_write(ADDR_SS_SEL, 8'b0000_0100);
        reg_write(ADDR_TX_DATA, 8'h5A);

        #30;

        if (ss_n[2] == 1'b0 &&
            ss_n[0] == 1'b1 &&
            ss_n[1] == 1'b1 &&
            ss_n[3] == 1'b1)
            $display("SS_SEL PASS: only ss_n[2] asserted low");
        else
            $display("SS_SEL FAIL: unexpected ss_n pattern = %b", ss_n);

        timeout = 0;
        status_val = 8'h00;

        while (!status_val[1] && timeout < 200) begin
            reg_read(ADDR_STATUS, status_val);
            timeout = timeout + 1;
        end

        #50;
        $display("TB_REGBUS: run complete.");
        $finish;
    end

endmodule
