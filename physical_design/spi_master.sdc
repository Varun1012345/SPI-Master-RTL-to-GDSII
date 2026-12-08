
# Clock definition
create_clock -name clk -period 20.0 [get_ports clk]

# Clock uncertainty
set_clock_uncertainty 0.2 [get_clocks clk]

# Input delays: assumed 2 ns
set_input_delay 2.0 -clock clk [get_ports {
    rst_n
    addr[*]
    wdata[*]
    wr_en
    rd_en
    miso
}]

# Output delays: assumed 2 ns
set_output_delay 2.0 -clock clk [get_ports {
    rdata[*]
    sclk
    ss_n[*]
    mosi
}]

# External input drive strength (excluding clock)
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 -pin Y [get_ports {
    rst_n
    addr[*]
    wdata[*]
    wr_en
    rd_en
    miso
}]

# External output load
set_load 0.033 [all_outputs]
