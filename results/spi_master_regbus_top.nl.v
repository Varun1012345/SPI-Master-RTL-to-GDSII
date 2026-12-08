module spi_master_regbus_top (clk,
    miso,
    mosi,
    rd_en,
    rst_n,
    sclk,
    wr_en,
    addr,
    rdata,
    ss_n,
    wdata);
 input clk;
 input miso;
 output mosi;
 input rd_en;
 input rst_n;
 output sclk;
 input wr_en;
 input [7:0] addr;
 output [7:0] rdata;
 output [3:0] ss_n;
 input [7:0] wdata;

 wire _000_;
 wire _001_;
 wire _002_;
 wire _003_;
 wire _004_;
 wire _005_;
 wire _006_;
 wire _007_;
 wire _008_;
 wire _009_;
 wire _010_;
 wire _011_;
 wire _012_;
 wire _013_;
 wire _014_;
 wire _015_;
 wire _016_;
 wire _017_;
 wire _018_;
 wire _019_;
 wire _020_;
 wire _021_;
 wire _022_;
 wire _023_;
 wire _024_;
 wire _025_;
 wire _026_;
 wire _027_;
 wire _028_;
 wire _029_;
 wire _030_;
 wire _031_;
 wire _032_;
 wire _033_;
 wire _034_;
 wire _035_;
 wire _036_;
 wire _037_;
 wire _038_;
 wire _039_;
 wire _040_;
 wire _041_;
 wire _042_;
 wire _043_;
 wire _044_;
 wire _045_;
 wire _046_;
 wire _047_;
 wire _048_;
 wire _049_;
 wire _050_;
 wire _051_;
 wire _052_;
 wire _053_;
 wire _054_;
 wire _055_;
 wire _056_;
 wire _057_;
 wire _058_;
 wire _059_;
 wire _060_;
 wire _061_;
 wire _062_;
 wire _063_;
 wire _064_;
 wire _065_;
 wire _066_;
 wire _067_;
 wire _068_;
 wire _069_;
 wire _070_;
 wire _071_;
 wire _072_;
 wire _073_;
 wire _074_;
 wire _075_;
 wire _076_;
 wire _077_;
 wire _078_;
 wire _079_;
 wire _080_;
 wire _081_;
 wire _082_;
 wire _083_;
 wire _084_;
 wire _085_;
 wire _086_;
 wire _087_;
 wire _088_;
 wire _089_;
 wire _090_;
 wire _091_;
 wire _092_;
 wire _093_;
 wire _094_;
 wire _095_;
 wire _096_;
 wire _097_;
 wire _098_;
 wire _099_;
 wire _100_;
 wire _101_;
 wire _102_;
 wire _103_;
 wire _104_;
 wire _105_;
 wire _106_;
 wire _107_;
 wire _108_;
 wire _109_;
 wire _110_;
 wire _111_;
 wire _112_;
 wire _113_;
 wire _114_;
 wire _115_;
 wire _116_;
 wire _117_;
 wire _118_;
 wire _119_;
 wire _120_;
 wire _121_;
 wire _122_;
 wire _123_;
 wire _124_;
 wire _125_;
 wire _126_;
 wire _127_;
 wire _128_;
 wire _129_;
 wire _130_;
 wire _131_;
 wire _132_;
 wire _133_;
 wire _134_;
 wire _135_;
 wire _136_;
 wire _137_;
 wire _138_;
 wire _139_;
 wire _140_;
 wire _141_;
 wire _142_;
 wire _143_;
 wire _144_;
 wire _145_;
 wire _146_;
 wire _147_;
 wire _148_;
 wire _149_;
 wire _150_;
 wire _151_;
 wire _152_;
 wire _153_;
 wire _154_;
 wire _155_;
 wire _156_;
 wire _157_;
 wire _158_;
 wire _159_;
 wire _160_;
 wire _161_;
 wire _162_;
 wire _163_;
 wire _164_;
 wire _165_;
 wire net1;
 wire net2;
 wire net3;
 wire net4;
 wire net5;
 wire net6;
 wire net7;
 wire net8;
 wire \clkdiv_val[0] ;
 wire \clkdiv_val[1] ;
 wire \clkdiv_val[2] ;
 wire \clkdiv_val[3] ;
 wire \clkdiv_val[4] ;
 wire \clkdiv_val[5] ;
 wire \clkdiv_val[6] ;
 wire \clkdiv_val[7] ;
 wire cpha;
 wire cpol;
 wire enable;
 wire lsb_first;
 wire net9;
 wire net20;
 wire net21;
 wire net22;
 wire net23;
 wire net24;
 wire net25;
 wire net26;
 wire net27;
 wire net28;
 wire net10;
 wire \rx_data[0] ;
 wire \rx_data[1] ;
 wire \rx_data[2] ;
 wire \rx_data[3] ;
 wire \rx_data[4] ;
 wire \rx_data[5] ;
 wire \rx_data[6] ;
 wire \rx_data[7] ;
 wire net29;
 wire net30;
 wire net31;
 wire net32;
 wire net33;
 wire \ss_sel[0] ;
 wire \ss_sel[1] ;
 wire \ss_sel[2] ;
 wire \ss_sel[3] ;
 wire start;
 wire \tx_data[0] ;
 wire \tx_data[1] ;
 wire \tx_data[2] ;
 wire \tx_data[3] ;
 wire \tx_data[4] ;
 wire \tx_data[5] ;
 wire \tx_data[6] ;
 wire \tx_data[7] ;
 wire \u_regfile.ctrl_reg[4] ;
 wire \u_regfile.ctrl_reg[5] ;
 wire \u_regfile.ctrl_reg[6] ;
 wire \u_regfile.ctrl_reg[7] ;
 wire \u_regfile.done_latched ;
 wire \u_spi.sclk_en ;
 wire \u_spi.shreg_data[0] ;
 wire \u_spi.shreg_data[1] ;
 wire \u_spi.shreg_data[2] ;
 wire \u_spi.shreg_data[3] ;
 wire \u_spi.shreg_data[4] ;
 wire \u_spi.shreg_data[5] ;
 wire \u_spi.shreg_data[6] ;
 wire \u_spi.shreg_data[7] ;
 wire \u_spi.u_clkdiv.count[0] ;
 wire \u_spi.u_clkdiv.count[1] ;
 wire \u_spi.u_clkdiv.count[2] ;
 wire \u_spi.u_clkdiv.count[3] ;
 wire \u_spi.u_clkdiv.count[4] ;
 wire \u_spi.u_clkdiv.count[5] ;
 wire \u_spi.u_clkdiv.count[6] ;
 wire \u_spi.u_clkdiv.count[7] ;
 wire \u_spi.u_fsm.bit_count[0] ;
 wire \u_spi.u_fsm.bit_count[1] ;
 wire \u_spi.u_fsm.bit_count[2] ;
 wire \u_spi.u_fsm.bit_count[3] ;
 wire \u_spi.u_fsm.next_state[0] ;
 wire \u_spi.u_fsm.next_state[1] ;
 wire \u_spi.u_fsm.next_state[2] ;
 wire \u_spi.u_fsm.state[0] ;
 wire \u_spi.u_fsm.state[1] ;
 wire \u_spi.u_fsm.state[2] ;
 wire \u_spi.u_shreg.miso_q ;
 wire net11;
 wire net12;
 wire net13;
 wire net14;
 wire net15;
 wire net16;
 wire net17;
 wire net18;
 wire net19;
 wire net34;
 wire net35;
 wire net36;
 wire net37;
 wire net38;
 wire net39;
 wire clknet_0_clk;
 wire clknet_3_0__leaf_clk;
 wire clknet_3_1__leaf_clk;
 wire clknet_3_2__leaf_clk;
 wire clknet_3_3__leaf_clk;
 wire clknet_3_4__leaf_clk;
 wire clknet_3_5__leaf_clk;
 wire clknet_3_6__leaf_clk;
 wire clknet_3_7__leaf_clk;
 wire net40;
 wire net41;

 sky130_fd_sc_hd__fill_2 FILLER_0_113 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_123 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_139 ();
 sky130_fd_sc_hd__decap_12 FILLER_0_149 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_15 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_161 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_25 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_29 ();
 sky130_fd_sc_hd__decap_12 FILLER_0_3 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_37 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_49 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_55 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_57 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_94 ();
 sky130_fd_sc_hd__decap_4 FILLER_10_127 ();
 sky130_fd_sc_hd__decap_8 FILLER_10_144 ();
 sky130_fd_sc_hd__decap_3 FILLER_10_152 ();
 sky130_fd_sc_hd__fill_2 FILLER_10_161 ();
 sky130_fd_sc_hd__fill_1 FILLER_10_24 ();
 sky130_fd_sc_hd__fill_1 FILLER_10_3 ();
 sky130_fd_sc_hd__decap_8 FILLER_10_66 ();
 sky130_fd_sc_hd__fill_1 FILLER_10_74 ();
 sky130_fd_sc_hd__decap_12 FILLER_10_85 ();
 sky130_fd_sc_hd__decap_3 FILLER_10_97 ();
 sky130_fd_sc_hd__fill_2 FILLER_11_11 ();
 sky130_fd_sc_hd__decap_8 FILLER_11_119 ();
 sky130_fd_sc_hd__fill_2 FILLER_11_153 ();
 sky130_fd_sc_hd__fill_1 FILLER_11_162 ();
 sky130_fd_sc_hd__decap_4 FILLER_11_52 ();
 sky130_fd_sc_hd__decap_12 FILLER_11_57 ();
 sky130_fd_sc_hd__decap_3 FILLER_11_69 ();
 sky130_fd_sc_hd__decap_12 FILLER_12_127 ();
 sky130_fd_sc_hd__fill_1 FILLER_12_139 ();
 sky130_fd_sc_hd__decap_8 FILLER_12_146 ();
 sky130_fd_sc_hd__fill_1 FILLER_12_154 ();
 sky130_fd_sc_hd__decap_4 FILLER_12_23 ();
 sky130_fd_sc_hd__fill_1 FILLER_12_27 ();
 sky130_fd_sc_hd__decap_6 FILLER_12_78 ();
 sky130_fd_sc_hd__decap_4 FILLER_12_94 ();
 sky130_fd_sc_hd__decap_8 FILLER_13_103 ();
 sky130_fd_sc_hd__fill_1 FILLER_13_111 ();
 sky130_fd_sc_hd__fill_1 FILLER_13_113 ();
 sky130_fd_sc_hd__decap_3 FILLER_13_134 ();
 sky130_fd_sc_hd__fill_1 FILLER_13_18 ();
 sky130_fd_sc_hd__decap_12 FILLER_13_39 ();
 sky130_fd_sc_hd__decap_4 FILLER_13_51 ();
 sky130_fd_sc_hd__fill_1 FILLER_13_55 ();
 sky130_fd_sc_hd__decap_8 FILLER_13_57 ();
 sky130_fd_sc_hd__fill_2 FILLER_13_7 ();
 sky130_fd_sc_hd__decap_8 FILLER_14_107 ();
 sky130_fd_sc_hd__decap_12 FILLER_14_11 ();
 sky130_fd_sc_hd__fill_1 FILLER_14_115 ();
 sky130_fd_sc_hd__fill_1 FILLER_14_119 ();
 sky130_fd_sc_hd__decap_8 FILLER_14_123 ();
 sky130_fd_sc_hd__fill_1 FILLER_14_131 ();
 sky130_fd_sc_hd__decap_4 FILLER_14_135 ();
 sky130_fd_sc_hd__fill_1 FILLER_14_139 ();
 sky130_fd_sc_hd__decap_12 FILLER_14_141 ();
 sky130_fd_sc_hd__decap_8 FILLER_14_153 ();
 sky130_fd_sc_hd__fill_2 FILLER_14_161 ();
 sky130_fd_sc_hd__decap_4 FILLER_14_23 ();
 sky130_fd_sc_hd__fill_1 FILLER_14_27 ();
 sky130_fd_sc_hd__decap_12 FILLER_14_29 ();
 sky130_fd_sc_hd__decap_4 FILLER_14_41 ();
 sky130_fd_sc_hd__decap_8 FILLER_14_65 ();
 sky130_fd_sc_hd__fill_2 FILLER_14_73 ();
 sky130_fd_sc_hd__fill_2 FILLER_14_85 ();
 sky130_fd_sc_hd__decap_6 FILLER_15_101 ();
 sky130_fd_sc_hd__fill_1 FILLER_15_107 ();
 sky130_fd_sc_hd__decap_4 FILLER_15_11 ();
 sky130_fd_sc_hd__decap_8 FILLER_15_140 ();
 sky130_fd_sc_hd__decap_3 FILLER_15_148 ();
 sky130_fd_sc_hd__decap_6 FILLER_15_157 ();
 sky130_fd_sc_hd__fill_1 FILLER_15_35 ();
 sky130_fd_sc_hd__fill_1 FILLER_15_66 ();
 sky130_fd_sc_hd__decap_4 FILLER_15_87 ();
 sky130_fd_sc_hd__fill_1 FILLER_15_91 ();
 sky130_fd_sc_hd__fill_1 FILLER_16_141 ();
 sky130_fd_sc_hd__fill_1 FILLER_16_162 ();
 sky130_fd_sc_hd__decap_4 FILLER_16_23 ();
 sky130_fd_sc_hd__fill_1 FILLER_16_27 ();
 sky130_fd_sc_hd__decap_8 FILLER_16_29 ();
 sky130_fd_sc_hd__fill_1 FILLER_16_37 ();
 sky130_fd_sc_hd__decap_4 FILLER_16_62 ();
 sky130_fd_sc_hd__fill_1 FILLER_16_66 ();
 sky130_fd_sc_hd__decap_6 FILLER_16_78 ();
 sky130_fd_sc_hd__decap_4 FILLER_16_85 ();
 sky130_fd_sc_hd__decap_6 FILLER_17_113 ();
 sky130_fd_sc_hd__fill_1 FILLER_17_119 ();
 sky130_fd_sc_hd__decap_4 FILLER_17_125 ();
 sky130_fd_sc_hd__fill_1 FILLER_17_129 ();
 sky130_fd_sc_hd__decap_12 FILLER_17_145 ();
 sky130_fd_sc_hd__decap_6 FILLER_17_157 ();
 sky130_fd_sc_hd__decap_4 FILLER_17_19 ();
 sky130_fd_sc_hd__fill_1 FILLER_17_23 ();
 sky130_fd_sc_hd__decap_6 FILLER_17_3 ();
 sky130_fd_sc_hd__decap_3 FILLER_17_53 ();
 sky130_fd_sc_hd__fill_2 FILLER_17_61 ();
 sky130_fd_sc_hd__decap_12 FILLER_17_76 ();
 sky130_fd_sc_hd__decap_4 FILLER_17_88 ();
 sky130_fd_sc_hd__fill_1 FILLER_17_9 ();
 sky130_fd_sc_hd__fill_2 FILLER_18_104 ();
 sky130_fd_sc_hd__decap_4 FILLER_18_128 ();
 sky130_fd_sc_hd__fill_1 FILLER_18_132 ();
 sky130_fd_sc_hd__decap_3 FILLER_18_141 ();
 sky130_fd_sc_hd__decap_4 FILLER_18_15 ();
 sky130_fd_sc_hd__fill_2 FILLER_18_161 ();
 sky130_fd_sc_hd__decap_6 FILLER_18_29 ();
 sky130_fd_sc_hd__decap_12 FILLER_18_3 ();
 sky130_fd_sc_hd__fill_2 FILLER_18_38 ();
 sky130_fd_sc_hd__fill_1 FILLER_18_49 ();
 sky130_fd_sc_hd__decap_6 FILLER_18_58 ();
 sky130_fd_sc_hd__decap_12 FILLER_18_92 ();
 sky130_fd_sc_hd__decap_8 FILLER_19_123 ();
 sky130_fd_sc_hd__fill_2 FILLER_19_131 ();
 sky130_fd_sc_hd__fill_2 FILLER_19_141 ();
 sky130_fd_sc_hd__decap_3 FILLER_19_3 ();
 sky130_fd_sc_hd__fill_2 FILLER_19_35 ();
 sky130_fd_sc_hd__decap_3 FILLER_19_41 ();
 sky130_fd_sc_hd__decap_12 FILLER_19_57 ();
 sky130_fd_sc_hd__fill_1 FILLER_19_69 ();
 sky130_fd_sc_hd__fill_2 FILLER_19_98 ();
 sky130_fd_sc_hd__decap_3 FILLER_1_11 ();
 sky130_fd_sc_hd__decap_3 FILLER_1_113 ();
 sky130_fd_sc_hd__fill_2 FILLER_1_135 ();
 sky130_fd_sc_hd__decap_8 FILLER_1_3 ();
 sky130_fd_sc_hd__fill_2 FILLER_1_34 ();
 sky130_fd_sc_hd__fill_2 FILLER_1_57 ();
 sky130_fd_sc_hd__decap_12 FILLER_20_118 ();
 sky130_fd_sc_hd__decap_8 FILLER_20_130 ();
 sky130_fd_sc_hd__fill_2 FILLER_20_138 ();
 sky130_fd_sc_hd__decap_4 FILLER_20_141 ();
 sky130_fd_sc_hd__decap_12 FILLER_20_148 ();
 sky130_fd_sc_hd__decap_3 FILLER_20_160 ();
 sky130_fd_sc_hd__decap_4 FILLER_20_23 ();
 sky130_fd_sc_hd__fill_1 FILLER_20_27 ();
 sky130_fd_sc_hd__fill_1 FILLER_20_49 ();
 sky130_fd_sc_hd__decap_4 FILLER_20_70 ();
 sky130_fd_sc_hd__fill_1 FILLER_20_83 ();
 sky130_fd_sc_hd__decap_4 FILLER_20_85 ();
 sky130_fd_sc_hd__fill_1 FILLER_20_89 ();
 sky130_fd_sc_hd__decap_8 FILLER_21_104 ();
 sky130_fd_sc_hd__decap_4 FILLER_21_133 ();
 sky130_fd_sc_hd__fill_1 FILLER_21_137 ();
 sky130_fd_sc_hd__decap_4 FILLER_21_15 ();
 sky130_fd_sc_hd__decap_8 FILLER_21_152 ();
 sky130_fd_sc_hd__decap_3 FILLER_21_160 ();
 sky130_fd_sc_hd__fill_1 FILLER_21_19 ();
 sky130_fd_sc_hd__fill_2 FILLER_21_29 ();
 sky130_fd_sc_hd__decap_12 FILLER_21_3 ();
 sky130_fd_sc_hd__fill_2 FILLER_21_54 ();
 sky130_fd_sc_hd__decap_12 FILLER_21_60 ();
 sky130_fd_sc_hd__decap_12 FILLER_21_72 ();
 sky130_fd_sc_hd__fill_1 FILLER_21_84 ();
 sky130_fd_sc_hd__decap_6 FILLER_21_93 ();
 sky130_fd_sc_hd__fill_1 FILLER_21_99 ();
 sky130_fd_sc_hd__fill_2 FILLER_22_109 ();
 sky130_fd_sc_hd__decap_4 FILLER_22_136 ();
 sky130_fd_sc_hd__fill_2 FILLER_22_141 ();
 sky130_fd_sc_hd__fill_1 FILLER_22_27 ();
 sky130_fd_sc_hd__fill_2 FILLER_22_29 ();
 sky130_fd_sc_hd__decap_4 FILLER_22_3 ();
 sky130_fd_sc_hd__fill_1 FILLER_22_47 ();
 sky130_fd_sc_hd__decap_4 FILLER_22_65 ();
 sky130_fd_sc_hd__fill_1 FILLER_22_69 ();
 sky130_fd_sc_hd__fill_1 FILLER_22_79 ();
 sky130_fd_sc_hd__decap_12 FILLER_22_97 ();
 sky130_fd_sc_hd__decap_4 FILLER_23_108 ();
 sky130_fd_sc_hd__fill_1 FILLER_23_113 ();
 sky130_fd_sc_hd__decap_4 FILLER_23_132 ();
 sky130_fd_sc_hd__decap_12 FILLER_23_151 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_32 ();
 sky130_fd_sc_hd__fill_2 FILLER_23_97 ();
 sky130_fd_sc_hd__fill_2 FILLER_24_141 ();
 sky130_fd_sc_hd__decap_12 FILLER_24_15 ();
 sky130_fd_sc_hd__fill_1 FILLER_24_27 ();
 sky130_fd_sc_hd__fill_2 FILLER_24_29 ();
 sky130_fd_sc_hd__decap_12 FILLER_24_3 ();
 sky130_fd_sc_hd__decap_4 FILLER_24_51 ();
 sky130_fd_sc_hd__fill_1 FILLER_24_55 ();
 sky130_fd_sc_hd__decap_12 FILLER_24_64 ();
 sky130_fd_sc_hd__decap_8 FILLER_24_76 ();
 sky130_fd_sc_hd__decap_8 FILLER_24_85 ();
 sky130_fd_sc_hd__fill_2 FILLER_24_93 ();
 sky130_fd_sc_hd__fill_2 FILLER_25_101 ();
 sky130_fd_sc_hd__decap_8 FILLER_25_113 ();
 sky130_fd_sc_hd__decap_3 FILLER_25_121 ();
 sky130_fd_sc_hd__decap_12 FILLER_25_147 ();
 sky130_fd_sc_hd__decap_12 FILLER_25_15 ();
 sky130_fd_sc_hd__decap_4 FILLER_25_159 ();
 sky130_fd_sc_hd__decap_12 FILLER_25_27 ();
 sky130_fd_sc_hd__decap_12 FILLER_25_3 ();
 sky130_fd_sc_hd__decap_12 FILLER_25_39 ();
 sky130_fd_sc_hd__decap_4 FILLER_25_51 ();
 sky130_fd_sc_hd__fill_1 FILLER_25_55 ();
 sky130_fd_sc_hd__decap_12 FILLER_25_57 ();
 sky130_fd_sc_hd__decap_12 FILLER_25_69 ();
 sky130_fd_sc_hd__decap_12 FILLER_25_81 ();
 sky130_fd_sc_hd__decap_8 FILLER_25_93 ();
 sky130_fd_sc_hd__decap_12 FILLER_26_119 ();
 sky130_fd_sc_hd__fill_1 FILLER_26_131 ();
 sky130_fd_sc_hd__fill_2 FILLER_26_138 ();
 sky130_fd_sc_hd__decap_12 FILLER_26_141 ();
 sky130_fd_sc_hd__decap_12 FILLER_26_15 ();
 sky130_fd_sc_hd__decap_8 FILLER_26_153 ();
 sky130_fd_sc_hd__fill_2 FILLER_26_161 ();
 sky130_fd_sc_hd__fill_1 FILLER_26_27 ();
 sky130_fd_sc_hd__decap_12 FILLER_26_29 ();
 sky130_fd_sc_hd__decap_12 FILLER_26_3 ();
 sky130_fd_sc_hd__decap_12 FILLER_26_41 ();
 sky130_fd_sc_hd__decap_12 FILLER_26_53 ();
 sky130_fd_sc_hd__decap_12 FILLER_26_65 ();
 sky130_fd_sc_hd__decap_6 FILLER_26_77 ();
 sky130_fd_sc_hd__fill_1 FILLER_26_83 ();
 sky130_fd_sc_hd__decap_12 FILLER_26_85 ();
 sky130_fd_sc_hd__fill_2 FILLER_26_97 ();
 sky130_fd_sc_hd__decap_3 FILLER_27_109 ();
 sky130_fd_sc_hd__fill_2 FILLER_27_113 ();
 sky130_fd_sc_hd__decap_12 FILLER_27_119 ();
 sky130_fd_sc_hd__decap_8 FILLER_27_131 ();
 sky130_fd_sc_hd__fill_1 FILLER_27_139 ();
 sky130_fd_sc_hd__decap_12 FILLER_27_141 ();
 sky130_fd_sc_hd__decap_12 FILLER_27_15 ();
 sky130_fd_sc_hd__decap_8 FILLER_27_153 ();
 sky130_fd_sc_hd__fill_2 FILLER_27_161 ();
 sky130_fd_sc_hd__fill_1 FILLER_27_27 ();
 sky130_fd_sc_hd__decap_12 FILLER_27_29 ();
 sky130_fd_sc_hd__decap_12 FILLER_27_3 ();
 sky130_fd_sc_hd__decap_12 FILLER_27_41 ();
 sky130_fd_sc_hd__decap_3 FILLER_27_53 ();
 sky130_fd_sc_hd__decap_12 FILLER_27_57 ();
 sky130_fd_sc_hd__decap_8 FILLER_27_73 ();
 sky130_fd_sc_hd__decap_3 FILLER_27_81 ();
 sky130_fd_sc_hd__decap_12 FILLER_27_85 ();
 sky130_fd_sc_hd__decap_12 FILLER_27_97 ();
 sky130_fd_sc_hd__decap_12 FILLER_2_104 ();
 sky130_fd_sc_hd__decap_4 FILLER_2_116 ();
 sky130_fd_sc_hd__fill_1 FILLER_2_120 ();
 sky130_fd_sc_hd__decap_4 FILLER_2_126 ();
 sky130_fd_sc_hd__fill_1 FILLER_2_130 ();
 sky130_fd_sc_hd__decap_4 FILLER_2_15 ();
 sky130_fd_sc_hd__fill_1 FILLER_2_27 ();
 sky130_fd_sc_hd__fill_1 FILLER_2_29 ();
 sky130_fd_sc_hd__decap_12 FILLER_2_3 ();
 sky130_fd_sc_hd__decap_3 FILLER_2_50 ();
 sky130_fd_sc_hd__decap_6 FILLER_2_73 ();
 sky130_fd_sc_hd__fill_1 FILLER_2_83 ();
 sky130_fd_sc_hd__decap_6 FILLER_2_85 ();
 sky130_fd_sc_hd__fill_1 FILLER_2_95 ();
 sky130_fd_sc_hd__fill_2 FILLER_2_99 ();
 sky130_fd_sc_hd__decap_3 FILLER_3_109 ();
 sky130_fd_sc_hd__decap_8 FILLER_3_133 ();
 sky130_fd_sc_hd__fill_2 FILLER_3_141 ();
 sky130_fd_sc_hd__decap_4 FILLER_3_15 ();
 sky130_fd_sc_hd__decap_3 FILLER_3_152 ();
 sky130_fd_sc_hd__decap_4 FILLER_3_27 ();
 sky130_fd_sc_hd__decap_12 FILLER_3_3 ();
 sky130_fd_sc_hd__fill_1 FILLER_3_31 ();
 sky130_fd_sc_hd__decap_12 FILLER_3_73 ();
 sky130_fd_sc_hd__decap_12 FILLER_3_85 ();
 sky130_fd_sc_hd__decap_12 FILLER_3_97 ();
 sky130_fd_sc_hd__fill_1 FILLER_4_123 ();
 sky130_fd_sc_hd__decap_6 FILLER_4_134 ();
 sky130_fd_sc_hd__fill_1 FILLER_4_162 ();
 sky130_fd_sc_hd__decap_8 FILLER_4_29 ();
 sky130_fd_sc_hd__decap_4 FILLER_4_90 ();
 sky130_fd_sc_hd__decap_3 FILLER_5_122 ();
 sky130_fd_sc_hd__decap_8 FILLER_5_139 ();
 sky130_fd_sc_hd__fill_2 FILLER_5_147 ();
 sky130_fd_sc_hd__decap_4 FILLER_5_15 ();
 sky130_fd_sc_hd__fill_1 FILLER_5_19 ();
 sky130_fd_sc_hd__decap_12 FILLER_5_3 ();
 sky130_fd_sc_hd__decap_6 FILLER_5_35 ();
 sky130_fd_sc_hd__fill_1 FILLER_5_41 ();
 sky130_fd_sc_hd__decap_3 FILLER_5_53 ();
 sky130_fd_sc_hd__decap_3 FILLER_5_57 ();
 sky130_fd_sc_hd__decap_3 FILLER_5_75 ();
 sky130_fd_sc_hd__decap_6 FILLER_6_115 ();
 sky130_fd_sc_hd__fill_2 FILLER_6_141 ();
 sky130_fd_sc_hd__decap_4 FILLER_6_23 ();
 sky130_fd_sc_hd__fill_1 FILLER_6_27 ();
 sky130_fd_sc_hd__decap_4 FILLER_6_29 ();
 sky130_fd_sc_hd__decap_12 FILLER_6_40 ();
 sky130_fd_sc_hd__decap_12 FILLER_6_52 ();
 sky130_fd_sc_hd__fill_1 FILLER_6_64 ();
 sky130_fd_sc_hd__decap_12 FILLER_6_70 ();
 sky130_fd_sc_hd__fill_2 FILLER_6_82 ();
 sky130_fd_sc_hd__decap_12 FILLER_6_85 ();
 sky130_fd_sc_hd__decap_6 FILLER_6_97 ();
 sky130_fd_sc_hd__decap_4 FILLER_7_108 ();
 sky130_fd_sc_hd__fill_1 FILLER_7_117 ();
 sky130_fd_sc_hd__decap_3 FILLER_7_125 ();
 sky130_fd_sc_hd__decap_12 FILLER_7_131 ();
 sky130_fd_sc_hd__fill_2 FILLER_7_153 ();
 sky130_fd_sc_hd__fill_2 FILLER_7_17 ();
 sky130_fd_sc_hd__decap_4 FILLER_7_3 ();
 sky130_fd_sc_hd__decap_8 FILLER_7_39 ();
 sky130_fd_sc_hd__fill_2 FILLER_7_47 ();
 sky130_fd_sc_hd__decap_4 FILLER_7_57 ();
 sky130_fd_sc_hd__fill_1 FILLER_7_61 ();
 sky130_fd_sc_hd__fill_1 FILLER_7_7 ();
 sky130_fd_sc_hd__fill_1 FILLER_7_82 ();
 sky130_fd_sc_hd__decap_8 FILLER_8_10 ();
 sky130_fd_sc_hd__decap_4 FILLER_8_120 ();
 sky130_fd_sc_hd__fill_1 FILLER_8_124 ();
 sky130_fd_sc_hd__fill_2 FILLER_8_138 ();
 sky130_fd_sc_hd__decap_8 FILLER_8_141 ();
 sky130_fd_sc_hd__fill_1 FILLER_8_18 ();
 sky130_fd_sc_hd__decap_8 FILLER_8_29 ();
 sky130_fd_sc_hd__fill_1 FILLER_8_3 ();
 sky130_fd_sc_hd__decap_6 FILLER_8_77 ();
 sky130_fd_sc_hd__fill_1 FILLER_8_83 ();
 sky130_fd_sc_hd__decap_6 FILLER_8_85 ();
 sky130_fd_sc_hd__fill_1 FILLER_8_91 ();
 sky130_fd_sc_hd__fill_1 FILLER_9_100 ();
 sky130_fd_sc_hd__fill_2 FILLER_9_110 ();
 sky130_fd_sc_hd__fill_2 FILLER_9_133 ();
 sky130_fd_sc_hd__decap_4 FILLER_9_144 ();
 sky130_fd_sc_hd__fill_1 FILLER_9_148 ();
 sky130_fd_sc_hd__decap_6 FILLER_9_21 ();
 sky130_fd_sc_hd__fill_1 FILLER_9_27 ();
 sky130_fd_sc_hd__decap_6 FILLER_9_37 ();
 sky130_fd_sc_hd__fill_1 FILLER_9_43 ();
 sky130_fd_sc_hd__decap_3 FILLER_9_53 ();
 sky130_fd_sc_hd__decap_6 FILLER_9_57 ();
 sky130_fd_sc_hd__fill_2 FILLER_9_7 ();
 sky130_fd_sc_hd__fill_2 FILLER_9_72 ();
 sky130_fd_sc_hd__decap_6 FILLER_9_94 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_0_Left_28 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_0_Right_0 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_10_Left_38 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_10_Right_10 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_11_Left_39 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_11_Right_11 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_12_Left_40 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_12_Right_12 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_13_Left_41 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_13_Right_13 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_14_Left_42 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_14_Right_14 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_15_Left_43 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_15_Right_15 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_16_Left_44 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_16_Right_16 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_17_Left_45 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_17_Right_17 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_18_Left_46 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_18_Right_18 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_19_Left_47 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_19_Right_19 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_1_Left_29 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_1_Right_1 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_20_Left_48 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_20_Right_20 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_21_Left_49 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_21_Right_21 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_22_Left_50 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_22_Right_22 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_23_Left_51 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_23_Right_23 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_24_Left_52 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_24_Right_24 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_25_Left_53 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_25_Right_25 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_26_Left_54 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_26_Right_26 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_27_Left_55 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_27_Right_27 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_2_Left_30 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_2_Right_2 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_3_Left_31 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_3_Right_3 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_4_Left_32 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_4_Right_4 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_5_Left_33 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_5_Right_5 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_6_Left_34 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_6_Right_6 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_7_Left_35 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_7_Right_7 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_8_Left_36 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_8_Right_8 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_9_Left_37 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_9_Right_9 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_56 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_57 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_58 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_59 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_60 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_83 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_84 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_85 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_11_86 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_11_87 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_12_88 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_12_89 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_12_90 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_13_91 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_13_92 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_14_93 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_14_94 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_14_95 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_15_96 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_15_97 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_16_100 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_16_98 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_16_99 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_17_101 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_17_102 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_18_103 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_18_104 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_18_105 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_19_106 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_19_107 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_1_61 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_1_62 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_20_108 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_20_109 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_20_110 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_21_111 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_21_112 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_22_113 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_22_114 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_22_115 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_23_116 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_23_117 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_24_118 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_24_119 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_24_120 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_25_121 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_25_122 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_26_123 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_26_124 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_26_125 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_27_126 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_27_127 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_27_128 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_27_129 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_27_130 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_63 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_64 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_65 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_3_66 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_3_67 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_68 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_69 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_70 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_5_71 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_5_72 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_73 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_74 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_75 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_7_76 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_7_77 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_78 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_79 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_80 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_9_81 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_9_82 ();
 sky130_fd_sc_hd__inv_1 _166_ (.A(net4),
    .Y(_060_));
 sky130_fd_sc_hd__inv_1 _167_ (.A(net19),
    .Y(_061_));
 sky130_fd_sc_hd__nor3b_1 _168_ (.A(\u_spi.u_fsm.state[1] ),
    .B(\u_spi.u_fsm.state[0] ),
    .C_N(\u_spi.u_fsm.state[2] ),
    .Y(_069_));
 sky130_fd_sc_hd__nor3_1 _169_ (.A(_066_),
    .B(_121_),
    .C(_122_),
    .Y(_026_));
 sky130_fd_sc_hd__mux2_1 _170_ (.A0(net13),
    .A1(\ss_sel[2] ),
    .S(_114_),
    .X(_025_));
 sky130_fd_sc_hd__mux2_1 _171_ (.A0(net12),
    .A1(cpol),
    .S(_111_),
    .X(_024_));
 sky130_fd_sc_hd__mux2_1 _172_ (.A0(\u_spi.shreg_data[4] ),
    .A1(\rx_data[4] ),
    .S(_099_),
    .X(_023_));
 sky130_fd_sc_hd__mux2_1 _173_ (.A0(net12),
    .A1(\tx_data[1] ),
    .S(_102_),
    .X(_022_));
 sky130_fd_sc_hd__mux2_1 _174_ (.A0(net16),
    .A1(\u_regfile.ctrl_reg[5] ),
    .S(_111_),
    .X(_021_));
 sky130_fd_sc_hd__nand2_1 _175_ (.A(\clkdiv_val[3] ),
    .B(net37),
    .Y(_123_));
 sky130_fd_sc_hd__nor3_1 _176_ (.A(net4),
    .B(_103_),
    .C(_112_),
    .Y(_124_));
 sky130_fd_sc_hd__a222oi_1 _177_ (.A1(lsb_first),
    .A2(net35),
    .B1(_113_),
    .B2(\ss_sel[3] ),
    .C1(net38),
    .C2(\rx_data[3] ),
    .Y(_125_));
 sky130_fd_sc_hd__nand2_1 _178_ (.A(_123_),
    .B(_125_),
    .Y(net24));
 sky130_fd_sc_hd__nor4bb_1 _179_ (.A(\u_spi.u_fsm.state[1] ),
    .B(\u_spi.u_fsm.state[0] ),
    .C_N(\u_spi.sclk_en ),
    .D_N(\u_spi.u_fsm.state[2] ),
    .Y(_070_));
 sky130_fd_sc_hd__nor2_1 _180_ (.A(_065_),
    .B(_107_),
    .Y(_126_));
 sky130_fd_sc_hd__nand2_1 _181_ (.A(\ss_sel[3] ),
    .B(_126_),
    .Y(net33));
 sky130_fd_sc_hd__a222oi_1 _182_ (.A1(\clkdiv_val[4] ),
    .A2(net37),
    .B1(net35),
    .B2(\u_regfile.ctrl_reg[4] ),
    .C1(net38),
    .C2(\rx_data[4] ),
    .Y(_127_));
 sky130_fd_sc_hd__inv_1 _183_ (.A(_127_),
    .Y(net25));
 sky130_fd_sc_hd__a21oi_1 _184_ (.A1(\u_spi.u_clkdiv.count[4] ),
    .A2(_080_),
    .B1(\u_spi.u_clkdiv.count[5] ),
    .Y(_128_));
 sky130_fd_sc_hd__nor3_1 _185_ (.A(_081_),
    .B(net34),
    .C(_128_),
    .Y(_006_));
 sky130_fd_sc_hd__xnor2_1 _186_ (.A(\u_spi.u_clkdiv.count[4] ),
    .B(_080_),
    .Y(_129_));
 sky130_fd_sc_hd__nor2_1 _187_ (.A(_097_),
    .B(_129_),
    .Y(_005_));
 sky130_fd_sc_hd__nor2_1 _188_ (.A(\u_spi.u_clkdiv.count[3] ),
    .B(_079_),
    .Y(_130_));
 sky130_fd_sc_hd__nor3_1 _189_ (.A(_080_),
    .B(net34),
    .C(_130_),
    .Y(_004_));
 sky130_fd_sc_hd__nor2b_1 _190_ (.A(cpha),
    .B_N(_070_),
    .Y(_071_));
 sky130_fd_sc_hd__nand2_1 _191_ (.A(\ss_sel[2] ),
    .B(_126_),
    .Y(net32));
 sky130_fd_sc_hd__a222oi_1 _192_ (.A1(\clkdiv_val[6] ),
    .A2(net37),
    .B1(net35),
    .B2(\u_regfile.ctrl_reg[6] ),
    .C1(net38),
    .C2(\rx_data[6] ),
    .Y(_131_));
 sky130_fd_sc_hd__inv_1 _193_ (.A(_131_),
    .Y(net27));
 sky130_fd_sc_hd__mux2_1 _194_ (.A0(net13),
    .A1(cpha),
    .S(_111_),
    .X(_020_));
 sky130_fd_sc_hd__a222oi_1 _195_ (.A1(\clkdiv_val[5] ),
    .A2(net37),
    .B1(net35),
    .B2(\u_regfile.ctrl_reg[5] ),
    .C1(net38),
    .C2(\rx_data[5] ),
    .Y(_132_));
 sky130_fd_sc_hd__inv_1 _196_ (.A(_132_),
    .Y(net26));
 sky130_fd_sc_hd__nor2_1 _197_ (.A(\u_spi.u_fsm.bit_count[0] ),
    .B(_064_),
    .Y(_133_));
 sky130_fd_sc_hd__nor2_1 _198_ (.A(_067_),
    .B(_133_),
    .Y(_019_));
 sky130_fd_sc_hd__xnor2_1 _199_ (.A(\u_spi.u_fsm.bit_count[3] ),
    .B(_122_),
    .Y(_134_));
 sky130_fd_sc_hd__nor2_1 _200_ (.A(_066_),
    .B(_134_),
    .Y(_018_));
 sky130_fd_sc_hd__a211oi_2 _201_ (.A1(cpha),
    .A2(_064_),
    .B1(_066_),
    .C1(_071_),
    .Y(_072_));
 sky130_fd_sc_hd__nand2_1 _202_ (.A(\tx_data[0] ),
    .B(net36),
    .Y(_135_));
 sky130_fd_sc_hd__mux2i_1 _203_ (.A0(\u_spi.u_shreg.miso_q ),
    .A1(\u_spi.shreg_data[1] ),
    .S(lsb_first),
    .Y(_136_));
 sky130_fd_sc_hd__o21ai_0 _204_ (.A1(net36),
    .A2(_136_),
    .B1(_135_),
    .Y(_137_));
 sky130_fd_sc_hd__mux2_1 _205_ (.A0(_137_),
    .A1(\u_spi.shreg_data[0] ),
    .S(_072_),
    .X(_017_));
 sky130_fd_sc_hd__nand2_1 _206_ (.A(\tx_data[1] ),
    .B(_066_),
    .Y(_138_));
 sky130_fd_sc_hd__mux2i_1 _207_ (.A0(\u_spi.shreg_data[0] ),
    .A1(\u_spi.shreg_data[2] ),
    .S(lsb_first),
    .Y(_139_));
 sky130_fd_sc_hd__o21ai_0 _208_ (.A1(net36),
    .A2(_139_),
    .B1(_138_),
    .Y(_140_));
 sky130_fd_sc_hd__mux2_1 _209_ (.A0(_140_),
    .A1(\u_spi.shreg_data[1] ),
    .S(_072_),
    .X(_016_));
 sky130_fd_sc_hd__nand2_1 _210_ (.A(\tx_data[4] ),
    .B(net36),
    .Y(_141_));
 sky130_fd_sc_hd__mux2i_1 _211_ (.A0(\u_spi.shreg_data[3] ),
    .A1(\u_spi.shreg_data[5] ),
    .S(lsb_first),
    .Y(_142_));
 sky130_fd_sc_hd__nand2_1 _212_ (.A(\tx_data[3] ),
    .B(net36),
    .Y(_073_));
 sky130_fd_sc_hd__o21ai_0 _213_ (.A1(net36),
    .A2(_142_),
    .B1(_141_),
    .Y(_143_));
 sky130_fd_sc_hd__mux2_1 _214_ (.A0(_143_),
    .A1(\u_spi.shreg_data[4] ),
    .S(_072_),
    .X(_015_));
 sky130_fd_sc_hd__nand4_1 _215_ (.A(\u_spi.u_fsm.bit_count[1] ),
    .B(\u_spi.u_fsm.bit_count[0] ),
    .C(\u_spi.u_fsm.bit_count[2] ),
    .D(\u_spi.u_fsm.state[0] ),
    .Y(_144_));
 sky130_fd_sc_hd__o21ai_0 _216_ (.A1(\u_spi.u_fsm.bit_count[3] ),
    .A2(_144_),
    .B1(_063_),
    .Y(_145_));
 sky130_fd_sc_hd__nand2_1 _217_ (.A(cpha),
    .B(_070_),
    .Y(_146_));
 sky130_fd_sc_hd__o21ai_0 _218_ (.A1(cpha),
    .A2(_145_),
    .B1(_146_),
    .Y(_147_));
 sky130_fd_sc_hd__mux2_1 _219_ (.A0(\u_spi.u_shreg.miso_q ),
    .A1(net9),
    .S(_147_),
    .X(_014_));
 sky130_fd_sc_hd__nand2_1 _220_ (.A(\tx_data[5] ),
    .B(net36),
    .Y(_148_));
 sky130_fd_sc_hd__mux2i_1 _221_ (.A0(\u_spi.shreg_data[4] ),
    .A1(\u_spi.shreg_data[6] ),
    .S(lsb_first),
    .Y(_149_));
 sky130_fd_sc_hd__o21ai_0 _222_ (.A1(net36),
    .A2(_149_),
    .B1(_148_),
    .Y(_150_));
 sky130_fd_sc_hd__mux2i_1 _223_ (.A0(\u_spi.shreg_data[2] ),
    .A1(\u_spi.shreg_data[4] ),
    .S(lsb_first),
    .Y(_074_));
 sky130_fd_sc_hd__mux2_1 _224_ (.A0(_150_),
    .A1(\u_spi.shreg_data[5] ),
    .S(_072_),
    .X(_013_));
 sky130_fd_sc_hd__mux2_1 _225_ (.A0(net17),
    .A1(\tx_data[6] ),
    .S(_102_),
    .X(_012_));
 sky130_fd_sc_hd__mux2_1 _226_ (.A0(\u_spi.shreg_data[7] ),
    .A1(\u_spi.shreg_data[0] ),
    .S(lsb_first),
    .X(net20));
 sky130_fd_sc_hd__a222oi_1 _227_ (.A1(\clkdiv_val[7] ),
    .A2(net37),
    .B1(net35),
    .B2(\u_regfile.ctrl_reg[7] ),
    .C1(\rx_data[7] ),
    .C2(net38),
    .Y(_151_));
 sky130_fd_sc_hd__inv_1 _228_ (.A(_151_),
    .Y(net28));
 sky130_fd_sc_hd__nand2_1 _229_ (.A(\ss_sel[0] ),
    .B(_126_),
    .Y(net30));
 sky130_fd_sc_hd__nand2_1 _230_ (.A(\ss_sel[1] ),
    .B(_126_),
    .Y(net31));
 sky130_fd_sc_hd__mux2_1 _231_ (.A0(net11),
    .A1(\clkdiv_val[0] ),
    .S(_105_),
    .X(_011_));
 sky130_fd_sc_hd__mux2_1 _232_ (.A0(net12),
    .A1(\ss_sel[1] ),
    .S(_114_),
    .X(_010_));
 sky130_fd_sc_hd__nor2_1 _233_ (.A(_062_),
    .B(_102_),
    .Y(_000_));
 sky130_fd_sc_hd__o21ai_0 _234_ (.A1(net36),
    .A2(_074_),
    .B1(_073_),
    .Y(_075_));
 sky130_fd_sc_hd__nand4b_1 _235_ (.A_N(\u_spi.u_fsm.state[2] ),
    .B(\u_spi.u_fsm.state[1] ),
    .C(\u_spi.u_fsm.state[0] ),
    .D(_145_),
    .Y(_152_));
 sky130_fd_sc_hd__nor2_1 _236_ (.A(\u_spi.u_fsm.state[1] ),
    .B(\u_spi.sclk_en ),
    .Y(_153_));
 sky130_fd_sc_hd__nor2_1 _237_ (.A(\u_spi.sclk_en ),
    .B(_099_),
    .Y(_154_));
 sky130_fd_sc_hd__a311oi_1 _238_ (.A1(enable),
    .A2(net40),
    .A3(_085_),
    .B1(_154_),
    .C1(_070_),
    .Y(_155_));
 sky130_fd_sc_hd__nand2_1 _239_ (.A(_152_),
    .B(_155_),
    .Y(\u_spi.u_fsm.next_state[0] ));
 sky130_fd_sc_hd__nor2b_1 _240_ (.A(\u_spi.sclk_en ),
    .B_N(\u_spi.u_fsm.state[2] ),
    .Y(_156_));
 sky130_fd_sc_hd__a211oi_1 _241_ (.A1(\u_spi.u_fsm.state[1] ),
    .A2(\u_spi.sclk_en ),
    .B1(_085_),
    .C1(_156_),
    .Y(\u_spi.u_fsm.next_state[1] ));
 sky130_fd_sc_hd__a21oi_1 _242_ (.A1(\u_spi.u_fsm.state[2] ),
    .A2(_153_),
    .B1(_063_),
    .Y(_157_));
 sky130_fd_sc_hd__nand2_1 _243_ (.A(_099_),
    .B(_157_),
    .Y(\u_spi.u_fsm.next_state[2] ));
 sky130_fd_sc_hd__nor2_1 _244_ (.A(\u_spi.u_clkdiv.count[0] ),
    .B(_097_),
    .Y(_001_));
 sky130_fd_sc_hd__mux2_1 _245_ (.A0(_075_),
    .A1(\u_spi.shreg_data[3] ),
    .S(_072_),
    .X(_058_));
 sky130_fd_sc_hd__xnor2_1 _246_ (.A(\u_spi.u_clkdiv.count[0] ),
    .B(\u_spi.u_clkdiv.count[1] ),
    .Y(_158_));
 sky130_fd_sc_hd__nor2_1 _247_ (.A(_097_),
    .B(_158_),
    .Y(_002_));
 sky130_fd_sc_hd__a21oi_1 _248_ (.A1(\u_spi.u_clkdiv.count[0] ),
    .A2(\u_spi.u_clkdiv.count[1] ),
    .B1(\u_spi.u_clkdiv.count[2] ),
    .Y(_159_));
 sky130_fd_sc_hd__nor3_1 _249_ (.A(_079_),
    .B(_097_),
    .C(_159_),
    .Y(_003_));
 sky130_fd_sc_hd__a22oi_1 _250_ (.A1(enable),
    .A2(_110_),
    .B1(_113_),
    .B2(\ss_sel[0] ),
    .Y(_160_));
 sky130_fd_sc_hd__a222oi_1 _251_ (.A1(\clkdiv_val[0] ),
    .A2(net37),
    .B1(_108_),
    .B2(_086_),
    .C1(_124_),
    .C2(\rx_data[0] ),
    .Y(_161_));
 sky130_fd_sc_hd__nand2_1 _252_ (.A(_160_),
    .B(_161_),
    .Y(net21));
 sky130_fd_sc_hd__a22oi_1 _253_ (.A1(cpol),
    .A2(_110_),
    .B1(_124_),
    .B2(\rx_data[1] ),
    .Y(_162_));
 sky130_fd_sc_hd__a222oi_1 _254_ (.A1(\clkdiv_val[1] ),
    .A2(_104_),
    .B1(_108_),
    .B2(\u_regfile.done_latched ),
    .C1(_113_),
    .C2(\ss_sel[1] ),
    .Y(_163_));
 sky130_fd_sc_hd__nand2_1 _255_ (.A(_162_),
    .B(_163_),
    .Y(net22));
 sky130_fd_sc_hd__nand2_1 _256_ (.A(\tx_data[7] ),
    .B(net36),
    .Y(_076_));
 sky130_fd_sc_hd__a22oi_1 _257_ (.A1(cpha),
    .A2(_110_),
    .B1(net38),
    .B2(\rx_data[2] ),
    .Y(_164_));
 sky130_fd_sc_hd__a222oi_1 _258_ (.A1(\clkdiv_val[2] ),
    .A2(_104_),
    .B1(_108_),
    .B2(_085_),
    .C1(_113_),
    .C2(\ss_sel[2] ),
    .Y(_165_));
 sky130_fd_sc_hd__nand2_1 _259_ (.A(_164_),
    .B(_165_),
    .Y(net23));
 sky130_fd_sc_hd__mux2i_1 _260_ (.A0(\u_spi.shreg_data[6] ),
    .A1(\u_spi.u_shreg.miso_q ),
    .S(lsb_first),
    .Y(_077_));
 sky130_fd_sc_hd__inv_1 _261_ (.A(enable),
    .Y(_062_));
 sky130_fd_sc_hd__o21ai_0 _262_ (.A1(net36),
    .A2(_077_),
    .B1(_076_),
    .Y(_078_));
 sky130_fd_sc_hd__mux2_1 _263_ (.A0(_078_),
    .A1(\u_spi.shreg_data[7] ),
    .S(_072_),
    .X(_057_));
 sky130_fd_sc_hd__and3_1 _264_ (.A(\u_spi.u_clkdiv.count[0] ),
    .B(\u_spi.u_clkdiv.count[2] ),
    .C(\u_spi.u_clkdiv.count[1] ),
    .X(_079_));
 sky130_fd_sc_hd__and4_1 _265_ (.A(\u_spi.u_clkdiv.count[3] ),
    .B(\u_spi.u_clkdiv.count[0] ),
    .C(\u_spi.u_clkdiv.count[2] ),
    .D(\u_spi.u_clkdiv.count[1] ),
    .X(_080_));
 sky130_fd_sc_hd__and3_1 _266_ (.A(\u_spi.u_clkdiv.count[5] ),
    .B(\u_spi.u_clkdiv.count[4] ),
    .C(_080_),
    .X(_081_));
 sky130_fd_sc_hd__and2_0 _267_ (.A(\u_spi.u_clkdiv.count[6] ),
    .B(_081_),
    .X(_082_));
 sky130_fd_sc_hd__a21oi_1 _268_ (.A1(\u_spi.u_clkdiv.count[6] ),
    .A2(_081_),
    .B1(\u_spi.u_clkdiv.count[7] ),
    .Y(_083_));
 sky130_fd_sc_hd__and3_1 _269_ (.A(\u_spi.u_clkdiv.count[6] ),
    .B(\u_spi.u_clkdiv.count[7] ),
    .C(_081_),
    .X(_084_));
 sky130_fd_sc_hd__nor3_1 _270_ (.A(\u_spi.u_fsm.state[2] ),
    .B(\u_spi.u_fsm.state[1] ),
    .C(\u_spi.u_fsm.state[0] ),
    .Y(_085_));
 sky130_fd_sc_hd__or3_1 _271_ (.A(\u_spi.u_fsm.state[2] ),
    .B(\u_spi.u_fsm.state[1] ),
    .C(\u_spi.u_fsm.state[0] ),
    .X(_086_));
 sky130_fd_sc_hd__and3b_1 _272_ (.A_N(\u_spi.u_fsm.state[2] ),
    .B(\u_spi.u_fsm.state[1] ),
    .C(\u_spi.sclk_en ),
    .X(_063_));
 sky130_fd_sc_hd__xnor2_1 _273_ (.A(\clkdiv_val[2] ),
    .B(\u_spi.u_clkdiv.count[2] ),
    .Y(_087_));
 sky130_fd_sc_hd__xnor2_1 _274_ (.A(\u_spi.u_clkdiv.count[0] ),
    .B(\clkdiv_val[0] ),
    .Y(_088_));
 sky130_fd_sc_hd__xnor2_1 _275_ (.A(\clkdiv_val[1] ),
    .B(\u_spi.u_clkdiv.count[1] ),
    .Y(_089_));
 sky130_fd_sc_hd__xnor2_1 _276_ (.A(\u_spi.u_clkdiv.count[5] ),
    .B(\clkdiv_val[5] ),
    .Y(_090_));
 sky130_fd_sc_hd__xnor2_1 _277_ (.A(\u_spi.u_clkdiv.count[6] ),
    .B(\clkdiv_val[6] ),
    .Y(_091_));
 sky130_fd_sc_hd__xnor2_1 _278_ (.A(\u_spi.u_clkdiv.count[3] ),
    .B(\clkdiv_val[3] ),
    .Y(_092_));
 sky130_fd_sc_hd__xnor2_1 _279_ (.A(\u_spi.u_clkdiv.count[7] ),
    .B(\clkdiv_val[7] ),
    .Y(_093_));
 sky130_fd_sc_hd__xnor2_1 _280_ (.A(\u_spi.u_clkdiv.count[4] ),
    .B(\clkdiv_val[4] ),
    .Y(_094_));
 sky130_fd_sc_hd__nand4_1 _281_ (.A(_087_),
    .B(_089_),
    .C(_090_),
    .D(_093_),
    .Y(_095_));
 sky130_fd_sc_hd__nand4_1 _282_ (.A(_088_),
    .B(_091_),
    .C(_092_),
    .D(_094_),
    .Y(_096_));
 sky130_fd_sc_hd__and4b_1 _283_ (.A_N(\u_spi.u_fsm.state[2] ),
    .B(\u_spi.u_fsm.state[1] ),
    .C(\u_spi.u_fsm.state[0] ),
    .D(\u_spi.sclk_en ),
    .X(_064_));
 sky130_fd_sc_hd__o21ai_0 _284_ (.A1(_095_),
    .A2(_096_),
    .B1(_086_),
    .Y(_097_));
 sky130_fd_sc_hd__nor3_1 _285_ (.A(_083_),
    .B(_084_),
    .C(net34),
    .Y(_008_));
 sky130_fd_sc_hd__nor2_1 _286_ (.A(\u_spi.u_clkdiv.count[6] ),
    .B(_081_),
    .Y(_098_));
 sky130_fd_sc_hd__nor3_1 _287_ (.A(_082_),
    .B(net34),
    .C(_098_),
    .Y(_007_));
 sky130_fd_sc_hd__nand3b_1 _288_ (.A_N(\u_spi.u_fsm.state[1] ),
    .B(\u_spi.u_fsm.state[0] ),
    .C(\u_spi.u_fsm.state[2] ),
    .Y(_099_));
 sky130_fd_sc_hd__mux2_1 _289_ (.A0(\u_spi.shreg_data[7] ),
    .A1(\rx_data[7] ),
    .S(_099_),
    .X(_056_));
 sky130_fd_sc_hd__or4_1 _290_ (.A(net6),
    .B(net5),
    .C(net7),
    .D(net8),
    .X(_100_));
 sky130_fd_sc_hd__or3b_1 _291_ (.A(net1),
    .B(net2),
    .C_N(net3),
    .X(_101_));
 sky130_fd_sc_hd__or4_1 _292_ (.A(_060_),
    .B(_061_),
    .C(_100_),
    .D(_101_),
    .X(_102_));
 sky130_fd_sc_hd__mux2_1 _293_ (.A0(net16),
    .A1(\tx_data[5] ),
    .S(_102_),
    .X(_055_));
 sky130_fd_sc_hd__nor2_1 _294_ (.A(\u_spi.u_fsm.state[2] ),
    .B(\u_spi.u_fsm.state[1] ),
    .Y(_065_));
 sky130_fd_sc_hd__or3_1 _295_ (.A(net3),
    .B(net1),
    .C(net2),
    .X(_103_));
 sky130_fd_sc_hd__nor3_1 _296_ (.A(_060_),
    .B(_100_),
    .C(_103_),
    .Y(_104_));
 sky130_fd_sc_hd__nand2_1 _297_ (.A(net19),
    .B(_104_),
    .Y(_105_));
 sky130_fd_sc_hd__mux2_1 _298_ (.A0(net12),
    .A1(\clkdiv_val[1] ),
    .S(_105_),
    .X(_054_));
 sky130_fd_sc_hd__mux2_1 _299_ (.A0(\u_spi.shreg_data[0] ),
    .A1(\rx_data[0] ),
    .S(_099_),
    .X(_053_));
 sky130_fd_sc_hd__mux2_1 _300_ (.A0(net13),
    .A1(\clkdiv_val[2] ),
    .S(_105_),
    .X(_052_));
 sky130_fd_sc_hd__nand2_1 _301_ (.A(\u_spi.u_fsm.state[2] ),
    .B(\u_spi.u_fsm.state[1] ),
    .Y(_106_));
 sky130_fd_sc_hd__nor2_1 _302_ (.A(\u_spi.u_fsm.state[0] ),
    .B(_106_),
    .Y(_107_));
 sky130_fd_sc_hd__nor3_1 _303_ (.A(net4),
    .B(_100_),
    .C(_101_),
    .Y(_108_));
 sky130_fd_sc_hd__nand3_1 _304_ (.A(net19),
    .B(net12),
    .C(_108_),
    .Y(_109_));
 sky130_fd_sc_hd__nor3b_2 _305_ (.A(\u_spi.u_fsm.state[2] ),
    .B(\u_spi.u_fsm.state[1] ),
    .C_N(\u_spi.u_fsm.state[0] ),
    .Y(_066_));
 sky130_fd_sc_hd__a21o_1 _306_ (.A1(net41),
    .A2(_109_),
    .B1(_107_),
    .X(_051_));
 sky130_fd_sc_hd__mux2_1 _307_ (.A0(net14),
    .A1(\clkdiv_val[3] ),
    .S(_105_),
    .X(_050_));
 sky130_fd_sc_hd__mux2_1 _308_ (.A0(\u_spi.shreg_data[3] ),
    .A1(\rx_data[3] ),
    .S(_099_),
    .X(_049_));
 sky130_fd_sc_hd__mux2_1 _309_ (.A0(net15),
    .A1(\clkdiv_val[4] ),
    .S(_105_),
    .X(_048_));
 sky130_fd_sc_hd__nor3_1 _310_ (.A(net4),
    .B(_100_),
    .C(_103_),
    .Y(_110_));
 sky130_fd_sc_hd__nand2_1 _311_ (.A(net19),
    .B(net35),
    .Y(_111_));
 sky130_fd_sc_hd__mux2_1 _312_ (.A0(net15),
    .A1(\u_regfile.ctrl_reg[4] ),
    .S(_111_),
    .X(_047_));
 sky130_fd_sc_hd__mux2_1 _313_ (.A0(net11),
    .A1(enable),
    .S(_111_),
    .X(_046_));
 sky130_fd_sc_hd__mux2_1 _314_ (.A0(net15),
    .A1(\tx_data[4] ),
    .S(_102_),
    .X(_045_));
 sky130_fd_sc_hd__mux2_1 _315_ (.A0(net11),
    .A1(\tx_data[0] ),
    .S(_102_),
    .X(_044_));
 sky130_fd_sc_hd__o21a_1 _316_ (.A1(_064_),
    .A2(_066_),
    .B1(\u_spi.u_fsm.bit_count[0] ),
    .X(_067_));
 sky130_fd_sc_hd__or4b_1 _317_ (.A(net6),
    .B(net7),
    .C(net8),
    .D_N(net5),
    .X(_112_));
 sky130_fd_sc_hd__nor3_1 _318_ (.A(net4),
    .B(_101_),
    .C(_112_),
    .Y(_113_));
 sky130_fd_sc_hd__nand2_1 _319_ (.A(net19),
    .B(_113_),
    .Y(_114_));
 sky130_fd_sc_hd__mux2_1 _320_ (.A0(net11),
    .A1(\ss_sel[0] ),
    .S(_114_),
    .X(_043_));
 sky130_fd_sc_hd__mux2_1 _321_ (.A0(net14),
    .A1(\ss_sel[3] ),
    .S(_114_),
    .X(_042_));
 sky130_fd_sc_hd__mux2_1 _322_ (.A0(net14),
    .A1(\tx_data[3] ),
    .S(_102_),
    .X(_041_));
 sky130_fd_sc_hd__mux2_1 _323_ (.A0(net18),
    .A1(\tx_data[7] ),
    .S(_102_),
    .X(_040_));
 sky130_fd_sc_hd__mux2_1 _324_ (.A0(net14),
    .A1(lsb_first),
    .S(_111_),
    .X(_039_));
 sky130_fd_sc_hd__mux2_1 _325_ (.A0(net18),
    .A1(\u_regfile.ctrl_reg[7] ),
    .S(_111_),
    .X(_038_));
 sky130_fd_sc_hd__mux2_1 _326_ (.A0(\u_spi.shreg_data[2] ),
    .A1(\rx_data[2] ),
    .S(_099_),
    .X(_037_));
 sky130_fd_sc_hd__a31oi_1 _327_ (.A1(\u_spi.u_fsm.bit_count[1] ),
    .A2(\u_spi.u_fsm.bit_count[0] ),
    .A3(_064_),
    .B1(_066_),
    .Y(_068_));
 sky130_fd_sc_hd__mux2_1 _328_ (.A0(\u_spi.shreg_data[6] ),
    .A1(\rx_data[6] ),
    .S(_099_),
    .X(_036_));
 sky130_fd_sc_hd__nand2_1 _329_ (.A(\tx_data[6] ),
    .B(net36),
    .Y(_115_));
 sky130_fd_sc_hd__mux2i_1 _330_ (.A0(\u_spi.shreg_data[5] ),
    .A1(\u_spi.shreg_data[7] ),
    .S(lsb_first),
    .Y(_116_));
 sky130_fd_sc_hd__o21ai_0 _331_ (.A1(net36),
    .A2(_116_),
    .B1(_115_),
    .Y(_117_));
 sky130_fd_sc_hd__mux2_1 _332_ (.A0(_117_),
    .A1(\u_spi.shreg_data[6] ),
    .S(_072_),
    .X(_035_));
 sky130_fd_sc_hd__nand2_1 _333_ (.A(\tx_data[2] ),
    .B(net36),
    .Y(_118_));
 sky130_fd_sc_hd__mux2i_1 _334_ (.A0(\u_spi.shreg_data[1] ),
    .A1(\u_spi.shreg_data[3] ),
    .S(lsb_first),
    .Y(_119_));
 sky130_fd_sc_hd__o21ai_0 _335_ (.A1(net36),
    .A2(_119_),
    .B1(_118_),
    .Y(_120_));
 sky130_fd_sc_hd__mux2_1 _336_ (.A0(_120_),
    .A1(\u_spi.shreg_data[2] ),
    .S(_072_),
    .X(_034_));
 sky130_fd_sc_hd__mux2_1 _337_ (.A0(net16),
    .A1(\clkdiv_val[5] ),
    .S(_105_),
    .X(_033_));
 sky130_fd_sc_hd__o21a_1 _338_ (.A1(\u_spi.u_fsm.bit_count[1] ),
    .A2(_067_),
    .B1(_068_),
    .X(_059_));
 sky130_fd_sc_hd__mux2_1 _339_ (.A0(net17),
    .A1(\clkdiv_val[6] ),
    .S(_105_),
    .X(_032_));
 sky130_fd_sc_hd__nor3_1 _340_ (.A(_085_),
    .B(_095_),
    .C(_096_),
    .Y(_009_));
 sky130_fd_sc_hd__mux2_1 _341_ (.A0(net18),
    .A1(\clkdiv_val[7] ),
    .S(_105_),
    .X(_031_));
 sky130_fd_sc_hd__mux2_1 _342_ (.A0(net13),
    .A1(\tx_data[2] ),
    .S(_102_),
    .X(_030_));
 sky130_fd_sc_hd__mux2_1 _343_ (.A0(net17),
    .A1(\u_regfile.ctrl_reg[6] ),
    .S(_111_),
    .X(_029_));
 sky130_fd_sc_hd__mux2_1 _344_ (.A0(\u_spi.shreg_data[1] ),
    .A1(\rx_data[1] ),
    .S(_099_),
    .X(_028_));
 sky130_fd_sc_hd__mux2_1 _345_ (.A0(\u_spi.shreg_data[5] ),
    .A1(\rx_data[5] ),
    .S(_099_),
    .X(_027_));
 sky130_fd_sc_hd__xor2_1 _346_ (.A(cpol),
    .B(_069_),
    .X(net29));
 sky130_fd_sc_hd__a21oi_1 _347_ (.A1(\u_spi.u_fsm.bit_count[1] ),
    .A2(_067_),
    .B1(\u_spi.u_fsm.bit_count[2] ),
    .Y(_121_));
 sky130_fd_sc_hd__and4_1 _348_ (.A(\u_spi.u_fsm.bit_count[1] ),
    .B(\u_spi.u_fsm.bit_count[0] ),
    .C(\u_spi.u_fsm.bit_count[2] ),
    .D(_064_),
    .X(_122_));
 sky130_fd_sc_hd__dfrtp_1 _349_ (.CLK(clknet_3_3__leaf_clk),
    .D(_011_),
    .RESET_B(net39),
    .Q(\clkdiv_val[0] ));
 sky130_fd_sc_hd__dfrtp_1 _350_ (.CLK(clknet_3_2__leaf_clk),
    .D(_054_),
    .RESET_B(net39),
    .Q(\clkdiv_val[1] ));
 sky130_fd_sc_hd__dfrtp_1 _351_ (.CLK(clknet_3_2__leaf_clk),
    .D(_052_),
    .RESET_B(net39),
    .Q(\clkdiv_val[2] ));
 sky130_fd_sc_hd__dfrtp_1 _352_ (.CLK(clknet_3_1__leaf_clk),
    .D(_050_),
    .RESET_B(net39),
    .Q(\clkdiv_val[3] ));
 sky130_fd_sc_hd__dfrtp_1 _353_ (.CLK(clknet_3_1__leaf_clk),
    .D(_048_),
    .RESET_B(net39),
    .Q(\clkdiv_val[4] ));
 sky130_fd_sc_hd__dfrtp_1 _354_ (.CLK(clknet_3_1__leaf_clk),
    .D(_033_),
    .RESET_B(net39),
    .Q(\clkdiv_val[5] ));
 sky130_fd_sc_hd__dfrtp_1 _355_ (.CLK(clknet_3_1__leaf_clk),
    .D(_032_),
    .RESET_B(net39),
    .Q(\clkdiv_val[6] ));
 sky130_fd_sc_hd__dfrtp_1 _356_ (.CLK(clknet_3_1__leaf_clk),
    .D(_031_),
    .RESET_B(net39),
    .Q(\clkdiv_val[7] ));
 sky130_fd_sc_hd__dfstp_1 _357_ (.CLK(clknet_3_2__leaf_clk),
    .D(_043_),
    .SET_B(net39),
    .Q(\ss_sel[0] ));
 sky130_fd_sc_hd__dfrtp_1 _358_ (.CLK(clknet_3_2__leaf_clk),
    .D(_010_),
    .RESET_B(net10),
    .Q(\ss_sel[1] ));
 sky130_fd_sc_hd__dfrtp_1 _359_ (.CLK(clknet_3_2__leaf_clk),
    .D(_025_),
    .RESET_B(net39),
    .Q(\ss_sel[2] ));
 sky130_fd_sc_hd__dfrtp_1 _360_ (.CLK(clknet_3_2__leaf_clk),
    .D(_042_),
    .RESET_B(net39),
    .Q(\ss_sel[3] ));
 sky130_fd_sc_hd__dfrtp_1 _361_ (.CLK(clknet_3_6__leaf_clk),
    .D(_044_),
    .RESET_B(net39),
    .Q(\tx_data[0] ));
 sky130_fd_sc_hd__dfrtp_1 _362_ (.CLK(clknet_3_6__leaf_clk),
    .D(_022_),
    .RESET_B(net39),
    .Q(\tx_data[1] ));
 sky130_fd_sc_hd__dfrtp_1 _363_ (.CLK(clknet_3_3__leaf_clk),
    .D(_030_),
    .RESET_B(net39),
    .Q(\tx_data[2] ));
 sky130_fd_sc_hd__dfrtp_1 _364_ (.CLK(clknet_3_1__leaf_clk),
    .D(_041_),
    .RESET_B(net39),
    .Q(\tx_data[3] ));
 sky130_fd_sc_hd__dfrtp_1 _365_ (.CLK(clknet_3_4__leaf_clk),
    .D(_045_),
    .RESET_B(net39),
    .Q(\tx_data[4] ));
 sky130_fd_sc_hd__dfrtp_1 _366_ (.CLK(clknet_3_4__leaf_clk),
    .D(_055_),
    .RESET_B(net39),
    .Q(\tx_data[5] ));
 sky130_fd_sc_hd__dfrtp_1 _367_ (.CLK(clknet_3_5__leaf_clk),
    .D(_012_),
    .RESET_B(net39),
    .Q(\tx_data[6] ));
 sky130_fd_sc_hd__dfrtp_1 _368_ (.CLK(clknet_3_5__leaf_clk),
    .D(_040_),
    .RESET_B(net39),
    .Q(\tx_data[7] ));
 sky130_fd_sc_hd__dfrtp_1 _369_ (.CLK(clknet_3_6__leaf_clk),
    .D(_046_),
    .RESET_B(net39),
    .Q(enable));
 sky130_fd_sc_hd__dfrtp_1 _370_ (.CLK(clknet_3_3__leaf_clk),
    .D(_024_),
    .RESET_B(net39),
    .Q(cpol));
 sky130_fd_sc_hd__dfrtp_1 _371_ (.CLK(clknet_3_3__leaf_clk),
    .D(_020_),
    .RESET_B(net39),
    .Q(cpha));
 sky130_fd_sc_hd__dfrtp_1 _372_ (.CLK(clknet_3_3__leaf_clk),
    .D(_039_),
    .RESET_B(net39),
    .Q(lsb_first));
 sky130_fd_sc_hd__dfrtp_1 _373_ (.CLK(clknet_3_1__leaf_clk),
    .D(_047_),
    .RESET_B(net39),
    .Q(\u_regfile.ctrl_reg[4] ));
 sky130_fd_sc_hd__dfrtp_1 _374_ (.CLK(clknet_3_1__leaf_clk),
    .D(_021_),
    .RESET_B(net39),
    .Q(\u_regfile.ctrl_reg[5] ));
 sky130_fd_sc_hd__dfrtp_1 _375_ (.CLK(clknet_3_0__leaf_clk),
    .D(_029_),
    .RESET_B(net39),
    .Q(\u_regfile.ctrl_reg[6] ));
 sky130_fd_sc_hd__dfrtp_1 _376_ (.CLK(clknet_3_1__leaf_clk),
    .D(_038_),
    .RESET_B(net39),
    .Q(\u_regfile.ctrl_reg[7] ));
 sky130_fd_sc_hd__dfrtp_1 _377_ (.CLK(clknet_3_2__leaf_clk),
    .D(_051_),
    .RESET_B(net39),
    .Q(\u_regfile.done_latched ));
 sky130_fd_sc_hd__dfrtp_1 _378_ (.CLK(clknet_3_7__leaf_clk),
    .D(_053_),
    .RESET_B(net39),
    .Q(\rx_data[0] ));
 sky130_fd_sc_hd__dfrtp_1 _379_ (.CLK(clknet_3_7__leaf_clk),
    .D(_028_),
    .RESET_B(net39),
    .Q(\rx_data[1] ));
 sky130_fd_sc_hd__dfrtp_1 _380_ (.CLK(clknet_3_6__leaf_clk),
    .D(_037_),
    .RESET_B(net39),
    .Q(\rx_data[2] ));
 sky130_fd_sc_hd__dfrtp_1 _381_ (.CLK(clknet_3_4__leaf_clk),
    .D(_049_),
    .RESET_B(net39),
    .Q(\rx_data[3] ));
 sky130_fd_sc_hd__dfrtp_1 _382_ (.CLK(clknet_3_4__leaf_clk),
    .D(_023_),
    .RESET_B(net39),
    .Q(\rx_data[4] ));
 sky130_fd_sc_hd__dfrtp_1 _383_ (.CLK(clknet_3_4__leaf_clk),
    .D(_027_),
    .RESET_B(net39),
    .Q(\rx_data[5] ));
 sky130_fd_sc_hd__dfrtp_1 _384_ (.CLK(clknet_3_5__leaf_clk),
    .D(_036_),
    .RESET_B(net39),
    .Q(\rx_data[6] ));
 sky130_fd_sc_hd__dfrtp_1 _385_ (.CLK(clknet_3_5__leaf_clk),
    .D(_056_),
    .RESET_B(net39),
    .Q(\rx_data[7] ));
 sky130_fd_sc_hd__dfrtp_1 _386_ (.CLK(clknet_3_7__leaf_clk),
    .D(_019_),
    .RESET_B(net39),
    .Q(\u_spi.u_fsm.bit_count[0] ));
 sky130_fd_sc_hd__dfrtp_1 _387_ (.CLK(clknet_3_7__leaf_clk),
    .D(_059_),
    .RESET_B(net39),
    .Q(\u_spi.u_fsm.bit_count[1] ));
 sky130_fd_sc_hd__dfrtp_1 _388_ (.CLK(clknet_3_7__leaf_clk),
    .D(_026_),
    .RESET_B(net39),
    .Q(\u_spi.u_fsm.bit_count[2] ));
 sky130_fd_sc_hd__dfrtp_1 _389_ (.CLK(clknet_3_7__leaf_clk),
    .D(_018_),
    .RESET_B(net39),
    .Q(\u_spi.u_fsm.bit_count[3] ));
 sky130_fd_sc_hd__dfrtp_1 _390_ (.CLK(clknet_3_7__leaf_clk),
    .D(_017_),
    .RESET_B(net39),
    .Q(\u_spi.shreg_data[0] ));
 sky130_fd_sc_hd__dfrtp_1 _391_ (.CLK(clknet_3_7__leaf_clk),
    .D(_016_),
    .RESET_B(net39),
    .Q(\u_spi.shreg_data[1] ));
 sky130_fd_sc_hd__dfrtp_1 _392_ (.CLK(clknet_3_5__leaf_clk),
    .D(_034_),
    .RESET_B(net39),
    .Q(\u_spi.shreg_data[2] ));
 sky130_fd_sc_hd__dfrtp_1 _393_ (.CLK(clknet_3_4__leaf_clk),
    .D(_058_),
    .RESET_B(net39),
    .Q(\u_spi.shreg_data[3] ));
 sky130_fd_sc_hd__dfrtp_1 _394_ (.CLK(clknet_3_5__leaf_clk),
    .D(_015_),
    .RESET_B(net39),
    .Q(\u_spi.shreg_data[4] ));
 sky130_fd_sc_hd__dfrtp_1 _395_ (.CLK(clknet_3_5__leaf_clk),
    .D(_013_),
    .RESET_B(net39),
    .Q(\u_spi.shreg_data[5] ));
 sky130_fd_sc_hd__dfrtp_1 _396_ (.CLK(clknet_3_5__leaf_clk),
    .D(_035_),
    .RESET_B(net39),
    .Q(\u_spi.shreg_data[6] ));
 sky130_fd_sc_hd__dfrtp_1 _397_ (.CLK(clknet_3_5__leaf_clk),
    .D(_057_),
    .RESET_B(net39),
    .Q(\u_spi.shreg_data[7] ));
 sky130_fd_sc_hd__dfrtp_1 _398_ (.CLK(clknet_3_7__leaf_clk),
    .D(_014_),
    .RESET_B(net39),
    .Q(\u_spi.u_shreg.miso_q ));
 sky130_fd_sc_hd__dfrtp_1 _399_ (.CLK(clknet_3_6__leaf_clk),
    .D(_000_),
    .RESET_B(net39),
    .Q(start));
 sky130_fd_sc_hd__dfrtp_1 _400_ (.CLK(clknet_3_6__leaf_clk),
    .D(\u_spi.u_fsm.next_state[0] ),
    .RESET_B(net39),
    .Q(\u_spi.u_fsm.state[0] ));
 sky130_fd_sc_hd__dfrtp_1 _401_ (.CLK(clknet_3_6__leaf_clk),
    .D(\u_spi.u_fsm.next_state[1] ),
    .RESET_B(net39),
    .Q(\u_spi.u_fsm.state[1] ));
 sky130_fd_sc_hd__dfrtp_1 _402_ (.CLK(clknet_3_7__leaf_clk),
    .D(\u_spi.u_fsm.next_state[2] ),
    .RESET_B(net39),
    .Q(\u_spi.u_fsm.state[2] ));
 sky130_fd_sc_hd__dfrtp_1 _403_ (.CLK(clknet_3_0__leaf_clk),
    .D(_001_),
    .RESET_B(net39),
    .Q(\u_spi.u_clkdiv.count[0] ));
 sky130_fd_sc_hd__dfrtp_1 _404_ (.CLK(clknet_3_0__leaf_clk),
    .D(_002_),
    .RESET_B(net39),
    .Q(\u_spi.u_clkdiv.count[1] ));
 sky130_fd_sc_hd__dfrtp_1 _405_ (.CLK(clknet_3_0__leaf_clk),
    .D(_003_),
    .RESET_B(net39),
    .Q(\u_spi.u_clkdiv.count[2] ));
 sky130_fd_sc_hd__dfrtp_1 _406_ (.CLK(clknet_3_0__leaf_clk),
    .D(_004_),
    .RESET_B(net39),
    .Q(\u_spi.u_clkdiv.count[3] ));
 sky130_fd_sc_hd__dfrtp_1 _407_ (.CLK(clknet_3_0__leaf_clk),
    .D(_005_),
    .RESET_B(net39),
    .Q(\u_spi.u_clkdiv.count[4] ));
 sky130_fd_sc_hd__dfrtp_1 _408_ (.CLK(clknet_3_0__leaf_clk),
    .D(_006_),
    .RESET_B(net39),
    .Q(\u_spi.u_clkdiv.count[5] ));
 sky130_fd_sc_hd__dfrtp_1 _409_ (.CLK(clknet_3_0__leaf_clk),
    .D(_007_),
    .RESET_B(net39),
    .Q(\u_spi.u_clkdiv.count[6] ));
 sky130_fd_sc_hd__dfrtp_1 _410_ (.CLK(clknet_3_0__leaf_clk),
    .D(_008_),
    .RESET_B(net39),
    .Q(\u_spi.u_clkdiv.count[7] ));
 sky130_fd_sc_hd__dfrtp_1 _411_ (.CLK(clknet_3_3__leaf_clk),
    .D(_009_),
    .RESET_B(net39),
    .Q(\u_spi.sclk_en ));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_0_clk (.A(clk),
    .X(clknet_0_clk));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_3_0__f_clk (.A(clknet_0_clk),
    .X(clknet_3_0__leaf_clk));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_3_1__f_clk (.A(clknet_0_clk),
    .X(clknet_3_1__leaf_clk));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_3_2__f_clk (.A(clknet_0_clk),
    .X(clknet_3_2__leaf_clk));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_3_3__f_clk (.A(clknet_0_clk),
    .X(clknet_3_3__leaf_clk));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_3_4__f_clk (.A(clknet_0_clk),
    .X(clknet_3_4__leaf_clk));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_3_5__f_clk (.A(clknet_0_clk),
    .X(clknet_3_5__leaf_clk));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_3_6__f_clk (.A(clknet_0_clk),
    .X(clknet_3_6__leaf_clk));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_3_7__f_clk (.A(clknet_0_clk),
    .X(clknet_3_7__leaf_clk));
 sky130_fd_sc_hd__clkbuf_1 clkload0 (.A(clknet_3_0__leaf_clk));
 sky130_fd_sc_hd__clkbuf_1 clkload1 (.A(clknet_3_1__leaf_clk));
 sky130_fd_sc_hd__clkinv_2 clkload2 (.A(clknet_3_2__leaf_clk));
 sky130_fd_sc_hd__bufinv_16 clkload3 (.A(clknet_3_3__leaf_clk));
 sky130_fd_sc_hd__bufinv_16 clkload4 (.A(clknet_3_4__leaf_clk));
 sky130_fd_sc_hd__clkbuf_1 clkload5 (.A(clknet_3_5__leaf_clk));
 sky130_fd_sc_hd__clkinv_2 clkload6 (.A(clknet_3_6__leaf_clk));
 sky130_fd_sc_hd__dlygate4sd3_1 hold40 (.A(start),
    .X(net40));
 sky130_fd_sc_hd__dlygate4sd3_1 hold41 (.A(\u_regfile.done_latched ),
    .X(net41));
 sky130_fd_sc_hd__buf_2 input1 (.A(addr[0]),
    .X(net1));
 sky130_fd_sc_hd__buf_4 input10 (.A(rst_n),
    .X(net10));
 sky130_fd_sc_hd__buf_2 input11 (.A(wdata[0]),
    .X(net11));
 sky130_fd_sc_hd__buf_2 input12 (.A(wdata[1]),
    .X(net12));
 sky130_fd_sc_hd__buf_2 input13 (.A(wdata[2]),
    .X(net13));
 sky130_fd_sc_hd__buf_2 input14 (.A(wdata[3]),
    .X(net14));
 sky130_fd_sc_hd__buf_2 input15 (.A(wdata[4]),
    .X(net15));
 sky130_fd_sc_hd__buf_2 input16 (.A(wdata[5]),
    .X(net16));
 sky130_fd_sc_hd__buf_2 input17 (.A(wdata[6]),
    .X(net17));
 sky130_fd_sc_hd__buf_2 input18 (.A(wdata[7]),
    .X(net18));
 sky130_fd_sc_hd__buf_2 input19 (.A(wr_en),
    .X(net19));
 sky130_fd_sc_hd__buf_2 input2 (.A(addr[1]),
    .X(net2));
 sky130_fd_sc_hd__buf_2 input3 (.A(addr[2]),
    .X(net3));
 sky130_fd_sc_hd__buf_2 input4 (.A(addr[3]),
    .X(net4));
 sky130_fd_sc_hd__buf_2 input5 (.A(addr[4]),
    .X(net5));
 sky130_fd_sc_hd__buf_2 input6 (.A(addr[5]),
    .X(net6));
 sky130_fd_sc_hd__buf_2 input7 (.A(addr[6]),
    .X(net7));
 sky130_fd_sc_hd__buf_2 input8 (.A(addr[7]),
    .X(net8));
 sky130_fd_sc_hd__buf_2 input9 (.A(miso),
    .X(net9));
 sky130_fd_sc_hd__buf_1 max_cap34 (.A(_097_),
    .X(net34));
 sky130_fd_sc_hd__clkbuf_2 max_cap35 (.A(_110_),
    .X(net35));
 sky130_fd_sc_hd__clkbuf_4 max_cap36 (.A(_066_),
    .X(net36));
 sky130_fd_sc_hd__clkbuf_2 max_cap37 (.A(_104_),
    .X(net37));
 sky130_fd_sc_hd__clkbuf_2 max_cap38 (.A(_124_),
    .X(net38));
 sky130_fd_sc_hd__buf_16 max_cap39 (.A(net10),
    .X(net39));
 sky130_fd_sc_hd__buf_2 output20 (.A(net20),
    .X(mosi));
 sky130_fd_sc_hd__buf_2 output21 (.A(net21),
    .X(rdata[0]));
 sky130_fd_sc_hd__buf_2 output22 (.A(net22),
    .X(rdata[1]));
 sky130_fd_sc_hd__buf_2 output23 (.A(net23),
    .X(rdata[2]));
 sky130_fd_sc_hd__buf_2 output24 (.A(net24),
    .X(rdata[3]));
 sky130_fd_sc_hd__buf_2 output25 (.A(net25),
    .X(rdata[4]));
 sky130_fd_sc_hd__buf_2 output26 (.A(net26),
    .X(rdata[5]));
 sky130_fd_sc_hd__buf_2 output27 (.A(net27),
    .X(rdata[6]));
 sky130_fd_sc_hd__buf_2 output28 (.A(net28),
    .X(rdata[7]));
 sky130_fd_sc_hd__buf_2 output29 (.A(net29),
    .X(sclk));
 sky130_fd_sc_hd__buf_2 output30 (.A(net30),
    .X(ss_n[0]));
 sky130_fd_sc_hd__buf_2 output31 (.A(net31),
    .X(ss_n[1]));
 sky130_fd_sc_hd__buf_2 output32 (.A(net32),
    .X(ss_n[2]));
 sky130_fd_sc_hd__buf_2 output33 (.A(net33),
    .X(ss_n[3]));
endmodule
