module serial_alu_bench (busy,
    c_out,
    clk,
    done,
    n_out,
    reset,
    start,
    v_out,
    z_out,
    a_in,
    alu_sel_in,
    b_in,
    result_out);
 output busy;
 output c_out;
 input clk;
 output done;
 output n_out;
 input reset;
 input start;
 output v_out;
 output z_out;
 input [3:0] a_in;
 input [2:0] alu_sel_in;
 input [3:0] b_in;
 output [3:0] result_out;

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
 wire net1;
 wire net2;
 wire net3;
 wire net4;
 wire \alu.a_shift[0] ;
 wire \alu.a_shift[1] ;
 wire \alu.a_shift[2] ;
 wire \alu.a_shift[3] ;
 wire \alu.alu_sel_reg[0] ;
 wire \alu.alu_sel_reg[1] ;
 wire \alu.alu_sel_reg[2] ;
 wire \alu.b_shift[0] ;
 wire \alu.b_shift[1] ;
 wire \alu.b_shift[2] ;
 wire \alu.b_shift[3] ;
 wire \alu.bit_count[0] ;
 wire \alu.bit_count[1] ;
 wire \alu.carry_reg ;
 wire \alu.previous_bit ;
 wire \alu.result_reg[0] ;
 wire \alu.result_reg[1] ;
 wire \alu.result_reg[2] ;
 wire \alu.shift_carry ;
 wire \alu.sign_a ;
 wire \alu.sign_b ;
 wire net5;
 wire net6;
 wire net7;
 wire net8;
 wire net9;
 wire net10;
 wire net11;
 wire net14;
 wire net15;
 wire net16;
 wire net17;
 wire net12;
 wire net18;
 wire net19;
 wire net20;
 wire net21;
 wire net13;
 wire net22;
 wire net23;
 wire clknet_0_clk;
 wire clknet_2_0__leaf_clk;
 wire clknet_2_1__leaf_clk;
 wire clknet_2_2__leaf_clk;
 wire clknet_2_3__leaf_clk;

 sky130_fd_sc_hd__decap_3 FILLER_0_109 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_113 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_116 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_119 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_12 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_122 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_125 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_128 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_131 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_134 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_137 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_15 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_18 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_21 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_24 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_27 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_3 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_45 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_48 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_51 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_54 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_57 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_6 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_75 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_9 ();
 sky130_fd_sc_hd__fill_2 FILLER_10_102 ();
 sky130_fd_sc_hd__decap_3 FILLER_10_11 ();
 sky130_fd_sc_hd__decap_3 FILLER_10_111 ();
 sky130_fd_sc_hd__fill_1 FILLER_10_114 ();
 sky130_fd_sc_hd__decap_3 FILLER_10_124 ();
 sky130_fd_sc_hd__decap_3 FILLER_10_127 ();
 sky130_fd_sc_hd__decap_3 FILLER_10_130 ();
 sky130_fd_sc_hd__decap_3 FILLER_10_133 ();
 sky130_fd_sc_hd__decap_3 FILLER_10_136 ();
 sky130_fd_sc_hd__decap_3 FILLER_10_14 ();
 sky130_fd_sc_hd__decap_3 FILLER_10_17 ();
 sky130_fd_sc_hd__decap_3 FILLER_10_20 ();
 sky130_fd_sc_hd__decap_3 FILLER_10_23 ();
 sky130_fd_sc_hd__fill_2 FILLER_10_26 ();
 sky130_fd_sc_hd__decap_3 FILLER_10_29 ();
 sky130_fd_sc_hd__decap_3 FILLER_10_32 ();
 sky130_fd_sc_hd__decap_3 FILLER_10_35 ();
 sky130_fd_sc_hd__decap_3 FILLER_10_38 ();
 sky130_fd_sc_hd__decap_3 FILLER_10_41 ();
 sky130_fd_sc_hd__decap_3 FILLER_10_44 ();
 sky130_fd_sc_hd__decap_3 FILLER_10_47 ();
 sky130_fd_sc_hd__decap_3 FILLER_10_50 ();
 sky130_fd_sc_hd__decap_3 FILLER_10_66 ();
 sky130_fd_sc_hd__decap_3 FILLER_10_69 ();
 sky130_fd_sc_hd__fill_2 FILLER_10_72 ();
 sky130_fd_sc_hd__decap_3 FILLER_10_85 ();
 sky130_fd_sc_hd__decap_3 FILLER_10_99 ();
 sky130_fd_sc_hd__decap_3 FILLER_11_100 ();
 sky130_fd_sc_hd__fill_1 FILLER_11_103 ();
 sky130_fd_sc_hd__fill_1 FILLER_11_113 ();
 sky130_fd_sc_hd__decap_3 FILLER_11_123 ();
 sky130_fd_sc_hd__decap_3 FILLER_11_126 ();
 sky130_fd_sc_hd__decap_3 FILLER_11_129 ();
 sky130_fd_sc_hd__decap_3 FILLER_11_132 ();
 sky130_fd_sc_hd__decap_3 FILLER_11_135 ();
 sky130_fd_sc_hd__fill_1 FILLER_11_138 ();
 sky130_fd_sc_hd__decap_3 FILLER_11_18 ();
 sky130_fd_sc_hd__decap_3 FILLER_11_21 ();
 sky130_fd_sc_hd__decap_3 FILLER_11_24 ();
 sky130_fd_sc_hd__decap_3 FILLER_11_27 ();
 sky130_fd_sc_hd__decap_3 FILLER_11_30 ();
 sky130_fd_sc_hd__decap_3 FILLER_11_33 ();
 sky130_fd_sc_hd__decap_3 FILLER_11_36 ();
 sky130_fd_sc_hd__decap_3 FILLER_11_39 ();
 sky130_fd_sc_hd__decap_3 FILLER_11_42 ();
 sky130_fd_sc_hd__decap_3 FILLER_11_45 ();
 sky130_fd_sc_hd__decap_3 FILLER_11_48 ();
 sky130_fd_sc_hd__decap_3 FILLER_11_51 ();
 sky130_fd_sc_hd__fill_2 FILLER_11_54 ();
 sky130_fd_sc_hd__decap_3 FILLER_11_57 ();
 sky130_fd_sc_hd__decap_3 FILLER_11_60 ();
 sky130_fd_sc_hd__fill_1 FILLER_11_75 ();
 sky130_fd_sc_hd__decap_3 FILLER_11_97 ();
 sky130_fd_sc_hd__decap_3 FILLER_12_102 ();
 sky130_fd_sc_hd__decap_3 FILLER_12_105 ();
 sky130_fd_sc_hd__decap_3 FILLER_12_108 ();
 sky130_fd_sc_hd__decap_3 FILLER_12_111 ();
 sky130_fd_sc_hd__decap_3 FILLER_12_119 ();
 sky130_fd_sc_hd__decap_3 FILLER_12_122 ();
 sky130_fd_sc_hd__decap_3 FILLER_12_125 ();
 sky130_fd_sc_hd__decap_3 FILLER_12_128 ();
 sky130_fd_sc_hd__decap_3 FILLER_12_131 ();
 sky130_fd_sc_hd__decap_3 FILLER_12_134 ();
 sky130_fd_sc_hd__fill_2 FILLER_12_137 ();
 sky130_fd_sc_hd__fill_1 FILLER_12_27 ();
 sky130_fd_sc_hd__decap_3 FILLER_12_46 ();
 sky130_fd_sc_hd__decap_3 FILLER_12_49 ();
 sky130_fd_sc_hd__decap_3 FILLER_12_52 ();
 sky130_fd_sc_hd__fill_2 FILLER_12_55 ();
 sky130_fd_sc_hd__fill_1 FILLER_12_83 ();
 sky130_fd_sc_hd__decap_3 FILLER_12_93 ();
 sky130_fd_sc_hd__decap_3 FILLER_12_96 ();
 sky130_fd_sc_hd__decap_3 FILLER_12_99 ();
 sky130_fd_sc_hd__decap_3 FILLER_13_101 ();
 sky130_fd_sc_hd__decap_3 FILLER_13_104 ();
 sky130_fd_sc_hd__decap_3 FILLER_13_107 ();
 sky130_fd_sc_hd__fill_2 FILLER_13_110 ();
 sky130_fd_sc_hd__decap_3 FILLER_13_128 ();
 sky130_fd_sc_hd__decap_3 FILLER_13_131 ();
 sky130_fd_sc_hd__decap_3 FILLER_13_134 ();
 sky130_fd_sc_hd__fill_2 FILLER_13_137 ();
 sky130_fd_sc_hd__decap_3 FILLER_13_28 ();
 sky130_fd_sc_hd__fill_1 FILLER_13_3 ();
 sky130_fd_sc_hd__decap_3 FILLER_13_31 ();
 sky130_fd_sc_hd__decap_3 FILLER_13_34 ();
 sky130_fd_sc_hd__decap_3 FILLER_13_37 ();
 sky130_fd_sc_hd__fill_1 FILLER_13_40 ();
 sky130_fd_sc_hd__decap_3 FILLER_13_53 ();
 sky130_fd_sc_hd__fill_2 FILLER_13_74 ();
 sky130_fd_sc_hd__decap_3 FILLER_13_83 ();
 sky130_fd_sc_hd__decap_3 FILLER_13_86 ();
 sky130_fd_sc_hd__decap_3 FILLER_13_89 ();
 sky130_fd_sc_hd__decap_3 FILLER_13_92 ();
 sky130_fd_sc_hd__decap_3 FILLER_13_95 ();
 sky130_fd_sc_hd__decap_3 FILLER_13_98 ();
 sky130_fd_sc_hd__decap_3 FILLER_14_109 ();
 sky130_fd_sc_hd__decap_3 FILLER_14_112 ();
 sky130_fd_sc_hd__decap_3 FILLER_14_115 ();
 sky130_fd_sc_hd__fill_1 FILLER_14_118 ();
 sky130_fd_sc_hd__decap_3 FILLER_14_127 ();
 sky130_fd_sc_hd__fill_1 FILLER_14_130 ();
 sky130_fd_sc_hd__decap_3 FILLER_14_15 ();
 sky130_fd_sc_hd__decap_3 FILLER_14_18 ();
 sky130_fd_sc_hd__fill_2 FILLER_14_26 ();
 sky130_fd_sc_hd__decap_3 FILLER_14_29 ();
 sky130_fd_sc_hd__decap_3 FILLER_14_3 ();
 sky130_fd_sc_hd__decap_3 FILLER_14_32 ();
 sky130_fd_sc_hd__decap_3 FILLER_14_43 ();
 sky130_fd_sc_hd__fill_1 FILLER_14_46 ();
 sky130_fd_sc_hd__decap_3 FILLER_14_6 ();
 sky130_fd_sc_hd__decap_3 FILLER_14_64 ();
 sky130_fd_sc_hd__decap_3 FILLER_14_67 ();
 sky130_fd_sc_hd__decap_3 FILLER_14_70 ();
 sky130_fd_sc_hd__decap_3 FILLER_14_73 ();
 sky130_fd_sc_hd__decap_3 FILLER_14_76 ();
 sky130_fd_sc_hd__decap_3 FILLER_14_79 ();
 sky130_fd_sc_hd__fill_2 FILLER_14_82 ();
 sky130_fd_sc_hd__decap_3 FILLER_14_85 ();
 sky130_fd_sc_hd__decap_3 FILLER_14_88 ();
 sky130_fd_sc_hd__fill_1 FILLER_14_9 ();
 sky130_fd_sc_hd__decap_3 FILLER_14_91 ();
 sky130_fd_sc_hd__fill_1 FILLER_14_99 ();
 sky130_fd_sc_hd__decap_3 FILLER_15_113 ();
 sky130_fd_sc_hd__decap_3 FILLER_15_116 ();
 sky130_fd_sc_hd__fill_2 FILLER_15_119 ();
 sky130_fd_sc_hd__decap_3 FILLER_15_12 ();
 sky130_fd_sc_hd__fill_1 FILLER_15_138 ();
 sky130_fd_sc_hd__decap_3 FILLER_15_15 ();
 sky130_fd_sc_hd__decap_3 FILLER_15_18 ();
 sky130_fd_sc_hd__decap_3 FILLER_15_21 ();
 sky130_fd_sc_hd__decap_3 FILLER_15_24 ();
 sky130_fd_sc_hd__decap_3 FILLER_15_27 ();
 sky130_fd_sc_hd__decap_3 FILLER_15_3 ();
 sky130_fd_sc_hd__decap_3 FILLER_15_30 ();
 sky130_fd_sc_hd__decap_3 FILLER_15_33 ();
 sky130_fd_sc_hd__decap_3 FILLER_15_36 ();
 sky130_fd_sc_hd__decap_3 FILLER_15_39 ();
 sky130_fd_sc_hd__decap_3 FILLER_15_42 ();
 sky130_fd_sc_hd__decap_3 FILLER_15_45 ();
 sky130_fd_sc_hd__decap_3 FILLER_15_48 ();
 sky130_fd_sc_hd__decap_3 FILLER_15_51 ();
 sky130_fd_sc_hd__fill_2 FILLER_15_54 ();
 sky130_fd_sc_hd__decap_3 FILLER_15_57 ();
 sky130_fd_sc_hd__decap_3 FILLER_15_6 ();
 sky130_fd_sc_hd__decap_3 FILLER_15_60 ();
 sky130_fd_sc_hd__decap_3 FILLER_15_63 ();
 sky130_fd_sc_hd__decap_3 FILLER_15_66 ();
 sky130_fd_sc_hd__decap_3 FILLER_15_69 ();
 sky130_fd_sc_hd__decap_3 FILLER_15_72 ();
 sky130_fd_sc_hd__decap_3 FILLER_15_82 ();
 sky130_fd_sc_hd__decap_3 FILLER_15_85 ();
 sky130_fd_sc_hd__decap_3 FILLER_15_88 ();
 sky130_fd_sc_hd__decap_3 FILLER_15_9 ();
 sky130_fd_sc_hd__decap_3 FILLER_15_91 ();
 sky130_fd_sc_hd__fill_1 FILLER_15_94 ();
 sky130_fd_sc_hd__decap_3 FILLER_16_100 ();
 sky130_fd_sc_hd__decap_3 FILLER_16_103 ();
 sky130_fd_sc_hd__decap_3 FILLER_16_106 ();
 sky130_fd_sc_hd__decap_3 FILLER_16_109 ();
 sky130_fd_sc_hd__decap_3 FILLER_16_112 ();
 sky130_fd_sc_hd__decap_3 FILLER_16_115 ();
 sky130_fd_sc_hd__decap_3 FILLER_16_118 ();
 sky130_fd_sc_hd__decap_3 FILLER_16_12 ();
 sky130_fd_sc_hd__decap_3 FILLER_16_121 ();
 sky130_fd_sc_hd__decap_3 FILLER_16_124 ();
 sky130_fd_sc_hd__decap_3 FILLER_16_127 ();
 sky130_fd_sc_hd__fill_1 FILLER_16_130 ();
 sky130_fd_sc_hd__decap_3 FILLER_16_15 ();
 sky130_fd_sc_hd__decap_3 FILLER_16_18 ();
 sky130_fd_sc_hd__decap_3 FILLER_16_21 ();
 sky130_fd_sc_hd__decap_3 FILLER_16_24 ();
 sky130_fd_sc_hd__fill_1 FILLER_16_27 ();
 sky130_fd_sc_hd__decap_3 FILLER_16_29 ();
 sky130_fd_sc_hd__decap_3 FILLER_16_3 ();
 sky130_fd_sc_hd__decap_3 FILLER_16_32 ();
 sky130_fd_sc_hd__decap_3 FILLER_16_35 ();
 sky130_fd_sc_hd__decap_3 FILLER_16_38 ();
 sky130_fd_sc_hd__decap_3 FILLER_16_41 ();
 sky130_fd_sc_hd__decap_3 FILLER_16_6 ();
 sky130_fd_sc_hd__fill_2 FILLER_16_64 ();
 sky130_fd_sc_hd__decap_3 FILLER_16_78 ();
 sky130_fd_sc_hd__decap_3 FILLER_16_81 ();
 sky130_fd_sc_hd__decap_3 FILLER_16_85 ();
 sky130_fd_sc_hd__decap_3 FILLER_16_88 ();
 sky130_fd_sc_hd__decap_3 FILLER_16_9 ();
 sky130_fd_sc_hd__decap_3 FILLER_16_91 ();
 sky130_fd_sc_hd__decap_3 FILLER_16_94 ();
 sky130_fd_sc_hd__decap_3 FILLER_16_97 ();
 sky130_fd_sc_hd__decap_3 FILLER_17_102 ();
 sky130_fd_sc_hd__decap_3 FILLER_17_105 ();
 sky130_fd_sc_hd__decap_3 FILLER_17_108 ();
 sky130_fd_sc_hd__decap_3 FILLER_17_11 ();
 sky130_fd_sc_hd__fill_1 FILLER_17_111 ();
 sky130_fd_sc_hd__decap_3 FILLER_17_113 ();
 sky130_fd_sc_hd__decap_3 FILLER_17_116 ();
 sky130_fd_sc_hd__decap_3 FILLER_17_119 ();
 sky130_fd_sc_hd__decap_3 FILLER_17_122 ();
 sky130_fd_sc_hd__decap_3 FILLER_17_125 ();
 sky130_fd_sc_hd__decap_3 FILLER_17_128 ();
 sky130_fd_sc_hd__decap_3 FILLER_17_131 ();
 sky130_fd_sc_hd__decap_3 FILLER_17_134 ();
 sky130_fd_sc_hd__fill_2 FILLER_17_137 ();
 sky130_fd_sc_hd__decap_3 FILLER_17_14 ();
 sky130_fd_sc_hd__fill_1 FILLER_17_17 ();
 sky130_fd_sc_hd__decap_3 FILLER_17_34 ();
 sky130_fd_sc_hd__fill_2 FILLER_17_37 ();
 sky130_fd_sc_hd__fill_1 FILLER_17_55 ();
 sky130_fd_sc_hd__decap_3 FILLER_17_57 ();
 sky130_fd_sc_hd__decap_3 FILLER_17_60 ();
 sky130_fd_sc_hd__decap_3 FILLER_17_63 ();
 sky130_fd_sc_hd__decap_3 FILLER_17_66 ();
 sky130_fd_sc_hd__decap_3 FILLER_17_69 ();
 sky130_fd_sc_hd__decap_3 FILLER_17_72 ();
 sky130_fd_sc_hd__fill_1 FILLER_17_75 ();
 sky130_fd_sc_hd__decap_3 FILLER_17_93 ();
 sky130_fd_sc_hd__decap_3 FILLER_17_96 ();
 sky130_fd_sc_hd__decap_3 FILLER_17_99 ();
 sky130_fd_sc_hd__decap_3 FILLER_18_106 ();
 sky130_fd_sc_hd__decap_3 FILLER_18_109 ();
 sky130_fd_sc_hd__decap_3 FILLER_18_112 ();
 sky130_fd_sc_hd__decap_3 FILLER_18_115 ();
 sky130_fd_sc_hd__fill_1 FILLER_18_138 ();
 sky130_fd_sc_hd__decap_3 FILLER_18_25 ();
 sky130_fd_sc_hd__decap_3 FILLER_18_3 ();
 sky130_fd_sc_hd__decap_3 FILLER_18_37 ();
 sky130_fd_sc_hd__fill_1 FILLER_18_40 ();
 sky130_fd_sc_hd__decap_3 FILLER_18_54 ();
 sky130_fd_sc_hd__decap_3 FILLER_18_57 ();
 sky130_fd_sc_hd__fill_2 FILLER_18_6 ();
 sky130_fd_sc_hd__decap_3 FILLER_18_60 ();
 sky130_fd_sc_hd__decap_3 FILLER_18_63 ();
 sky130_fd_sc_hd__decap_3 FILLER_18_66 ();
 sky130_fd_sc_hd__decap_3 FILLER_18_69 ();
 sky130_fd_sc_hd__decap_3 FILLER_18_72 ();
 sky130_fd_sc_hd__fill_1 FILLER_18_75 ();
 sky130_fd_sc_hd__fill_1 FILLER_18_85 ();
 sky130_fd_sc_hd__decap_3 FILLER_19_108 ();
 sky130_fd_sc_hd__fill_2 FILLER_19_11 ();
 sky130_fd_sc_hd__fill_1 FILLER_19_111 ();
 sky130_fd_sc_hd__fill_1 FILLER_19_113 ();
 sky130_fd_sc_hd__fill_1 FILLER_19_126 ();
 sky130_fd_sc_hd__fill_1 FILLER_19_40 ();
 sky130_fd_sc_hd__decap_3 FILLER_19_57 ();
 sky130_fd_sc_hd__decap_3 FILLER_19_60 ();
 sky130_fd_sc_hd__decap_3 FILLER_19_63 ();
 sky130_fd_sc_hd__fill_2 FILLER_19_66 ();
 sky130_fd_sc_hd__decap_3 FILLER_19_95 ();
 sky130_fd_sc_hd__fill_2 FILLER_19_98 ();
 sky130_fd_sc_hd__decap_3 FILLER_1_113 ();
 sky130_fd_sc_hd__decap_3 FILLER_1_116 ();
 sky130_fd_sc_hd__decap_3 FILLER_1_119 ();
 sky130_fd_sc_hd__decap_3 FILLER_1_12 ();
 sky130_fd_sc_hd__decap_3 FILLER_1_122 ();
 sky130_fd_sc_hd__decap_3 FILLER_1_125 ();
 sky130_fd_sc_hd__decap_3 FILLER_1_128 ();
 sky130_fd_sc_hd__decap_3 FILLER_1_131 ();
 sky130_fd_sc_hd__decap_3 FILLER_1_134 ();
 sky130_fd_sc_hd__fill_2 FILLER_1_137 ();
 sky130_fd_sc_hd__decap_3 FILLER_1_15 ();
 sky130_fd_sc_hd__decap_3 FILLER_1_18 ();
 sky130_fd_sc_hd__decap_3 FILLER_1_21 ();
 sky130_fd_sc_hd__decap_3 FILLER_1_24 ();
 sky130_fd_sc_hd__decap_3 FILLER_1_27 ();
 sky130_fd_sc_hd__decap_3 FILLER_1_3 ();
 sky130_fd_sc_hd__decap_3 FILLER_1_30 ();
 sky130_fd_sc_hd__decap_3 FILLER_1_33 ();
 sky130_fd_sc_hd__decap_3 FILLER_1_36 ();
 sky130_fd_sc_hd__decap_3 FILLER_1_57 ();
 sky130_fd_sc_hd__decap_3 FILLER_1_6 ();
 sky130_fd_sc_hd__decap_3 FILLER_1_60 ();
 sky130_fd_sc_hd__decap_3 FILLER_1_63 ();
 sky130_fd_sc_hd__decap_3 FILLER_1_66 ();
 sky130_fd_sc_hd__decap_3 FILLER_1_69 ();
 sky130_fd_sc_hd__decap_3 FILLER_1_72 ();
 sky130_fd_sc_hd__decap_3 FILLER_1_75 ();
 sky130_fd_sc_hd__fill_2 FILLER_1_78 ();
 sky130_fd_sc_hd__decap_3 FILLER_1_88 ();
 sky130_fd_sc_hd__decap_3 FILLER_1_9 ();
 sky130_fd_sc_hd__decap_3 FILLER_1_91 ();
 sky130_fd_sc_hd__fill_1 FILLER_1_94 ();
 sky130_fd_sc_hd__fill_1 FILLER_20_119 ();
 sky130_fd_sc_hd__decap_3 FILLER_20_12 ();
 sky130_fd_sc_hd__fill_2 FILLER_20_137 ();
 sky130_fd_sc_hd__decap_3 FILLER_20_15 ();
 sky130_fd_sc_hd__decap_3 FILLER_20_18 ();
 sky130_fd_sc_hd__decap_3 FILLER_20_3 ();
 sky130_fd_sc_hd__decap_3 FILLER_20_32 ();
 sky130_fd_sc_hd__decap_3 FILLER_20_35 ();
 sky130_fd_sc_hd__fill_2 FILLER_20_38 ();
 sky130_fd_sc_hd__decap_3 FILLER_20_6 ();
 sky130_fd_sc_hd__decap_3 FILLER_20_67 ();
 sky130_fd_sc_hd__decap_3 FILLER_20_70 ();
 sky130_fd_sc_hd__fill_2 FILLER_20_73 ();
 sky130_fd_sc_hd__decap_3 FILLER_20_9 ();
 sky130_fd_sc_hd__fill_1 FILLER_20_93 ();
 sky130_fd_sc_hd__decap_3 FILLER_21_113 ();
 sky130_fd_sc_hd__decap_3 FILLER_21_116 ();
 sky130_fd_sc_hd__decap_3 FILLER_21_119 ();
 sky130_fd_sc_hd__decap_3 FILLER_21_12 ();
 sky130_fd_sc_hd__decap_3 FILLER_21_122 ();
 sky130_fd_sc_hd__decap_3 FILLER_21_125 ();
 sky130_fd_sc_hd__decap_3 FILLER_21_128 ();
 sky130_fd_sc_hd__decap_3 FILLER_21_15 ();
 sky130_fd_sc_hd__decap_3 FILLER_21_18 ();
 sky130_fd_sc_hd__decap_3 FILLER_21_21 ();
 sky130_fd_sc_hd__decap_3 FILLER_21_24 ();
 sky130_fd_sc_hd__decap_3 FILLER_21_27 ();
 sky130_fd_sc_hd__decap_3 FILLER_21_3 ();
 sky130_fd_sc_hd__decap_3 FILLER_21_30 ();
 sky130_fd_sc_hd__decap_3 FILLER_21_33 ();
 sky130_fd_sc_hd__decap_3 FILLER_21_36 ();
 sky130_fd_sc_hd__decap_3 FILLER_21_57 ();
 sky130_fd_sc_hd__decap_3 FILLER_21_6 ();
 sky130_fd_sc_hd__decap_3 FILLER_21_60 ();
 sky130_fd_sc_hd__decap_3 FILLER_21_63 ();
 sky130_fd_sc_hd__decap_3 FILLER_21_66 ();
 sky130_fd_sc_hd__decap_3 FILLER_21_69 ();
 sky130_fd_sc_hd__decap_3 FILLER_21_72 ();
 sky130_fd_sc_hd__decap_3 FILLER_21_9 ();
 sky130_fd_sc_hd__decap_3 FILLER_21_92 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_100 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_103 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_106 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_109 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_112 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_12 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_123 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_126 ();
 sky130_fd_sc_hd__fill_2 FILLER_22_129 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_15 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_18 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_21 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_24 ();
 sky130_fd_sc_hd__fill_1 FILLER_22_27 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_29 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_3 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_32 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_35 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_38 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_41 ();
 sky130_fd_sc_hd__fill_1 FILLER_22_44 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_53 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_56 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_59 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_6 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_62 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_65 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_68 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_71 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_74 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_77 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_80 ();
 sky130_fd_sc_hd__fill_1 FILLER_22_83 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_85 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_88 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_9 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_91 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_94 ();
 sky130_fd_sc_hd__decap_3 FILLER_22_97 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_102 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_105 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_108 ();
 sky130_fd_sc_hd__fill_1 FILLER_23_111 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_12 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_121 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_124 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_127 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_130 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_133 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_136 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_15 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_18 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_21 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_24 ();
 sky130_fd_sc_hd__fill_1 FILLER_23_27 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_29 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_3 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_32 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_35 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_38 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_41 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_44 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_47 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_50 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_53 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_6 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_65 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_68 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_71 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_74 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_77 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_80 ();
 sky130_fd_sc_hd__fill_1 FILLER_23_83 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_85 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_88 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_9 ();
 sky130_fd_sc_hd__decap_3 FILLER_23_99 ();
 sky130_fd_sc_hd__decap_3 FILLER_2_119 ();
 sky130_fd_sc_hd__decap_3 FILLER_2_122 ();
 sky130_fd_sc_hd__decap_3 FILLER_2_125 ();
 sky130_fd_sc_hd__decap_3 FILLER_2_128 ();
 sky130_fd_sc_hd__decap_3 FILLER_2_131 ();
 sky130_fd_sc_hd__decap_3 FILLER_2_134 ();
 sky130_fd_sc_hd__fill_2 FILLER_2_137 ();
 sky130_fd_sc_hd__decap_3 FILLER_2_3 ();
 sky130_fd_sc_hd__fill_2 FILLER_2_37 ();
 sky130_fd_sc_hd__decap_3 FILLER_2_6 ();
 sky130_fd_sc_hd__decap_3 FILLER_2_71 ();
 sky130_fd_sc_hd__fill_2 FILLER_2_9 ();
 sky130_fd_sc_hd__decap_3 FILLER_3_100 ();
 sky130_fd_sc_hd__decap_3 FILLER_3_103 ();
 sky130_fd_sc_hd__decap_3 FILLER_3_106 ();
 sky130_fd_sc_hd__decap_3 FILLER_3_109 ();
 sky130_fd_sc_hd__decap_3 FILLER_3_113 ();
 sky130_fd_sc_hd__decap_3 FILLER_3_116 ();
 sky130_fd_sc_hd__decap_3 FILLER_3_119 ();
 sky130_fd_sc_hd__decap_3 FILLER_3_122 ();
 sky130_fd_sc_hd__decap_3 FILLER_3_125 ();
 sky130_fd_sc_hd__decap_3 FILLER_3_128 ();
 sky130_fd_sc_hd__decap_3 FILLER_3_131 ();
 sky130_fd_sc_hd__decap_3 FILLER_3_134 ();
 sky130_fd_sc_hd__fill_2 FILLER_3_137 ();
 sky130_fd_sc_hd__fill_2 FILLER_3_3 ();
 sky130_fd_sc_hd__decap_3 FILLER_3_30 ();
 sky130_fd_sc_hd__decap_3 FILLER_3_33 ();
 sky130_fd_sc_hd__decap_3 FILLER_3_36 ();
 sky130_fd_sc_hd__fill_1 FILLER_3_39 ();
 sky130_fd_sc_hd__decap_3 FILLER_3_48 ();
 sky130_fd_sc_hd__decap_3 FILLER_3_51 ();
 sky130_fd_sc_hd__fill_2 FILLER_3_54 ();
 sky130_fd_sc_hd__decap_3 FILLER_3_57 ();
 sky130_fd_sc_hd__decap_3 FILLER_3_60 ();
 sky130_fd_sc_hd__decap_3 FILLER_3_63 ();
 sky130_fd_sc_hd__decap_3 FILLER_3_66 ();
 sky130_fd_sc_hd__decap_3 FILLER_3_69 ();
 sky130_fd_sc_hd__decap_3 FILLER_3_72 ();
 sky130_fd_sc_hd__decap_3 FILLER_3_97 ();
 sky130_fd_sc_hd__decap_3 FILLER_4_102 ();
 sky130_fd_sc_hd__decap_3 FILLER_4_105 ();
 sky130_fd_sc_hd__decap_3 FILLER_4_108 ();
 sky130_fd_sc_hd__fill_2 FILLER_4_111 ();
 sky130_fd_sc_hd__decap_3 FILLER_4_12 ();
 sky130_fd_sc_hd__decap_3 FILLER_4_120 ();
 sky130_fd_sc_hd__decap_3 FILLER_4_123 ();
 sky130_fd_sc_hd__decap_3 FILLER_4_126 ();
 sky130_fd_sc_hd__decap_3 FILLER_4_129 ();
 sky130_fd_sc_hd__decap_3 FILLER_4_132 ();
 sky130_fd_sc_hd__decap_3 FILLER_4_135 ();
 sky130_fd_sc_hd__fill_1 FILLER_4_138 ();
 sky130_fd_sc_hd__decap_3 FILLER_4_15 ();
 sky130_fd_sc_hd__decap_3 FILLER_4_18 ();
 sky130_fd_sc_hd__fill_1 FILLER_4_21 ();
 sky130_fd_sc_hd__decap_3 FILLER_4_3 ();
 sky130_fd_sc_hd__decap_3 FILLER_4_35 ();
 sky130_fd_sc_hd__decap_3 FILLER_4_38 ();
 sky130_fd_sc_hd__decap_3 FILLER_4_41 ();
 sky130_fd_sc_hd__decap_3 FILLER_4_44 ();
 sky130_fd_sc_hd__decap_3 FILLER_4_47 ();
 sky130_fd_sc_hd__fill_2 FILLER_4_50 ();
 sky130_fd_sc_hd__decap_3 FILLER_4_6 ();
 sky130_fd_sc_hd__decap_3 FILLER_4_64 ();
 sky130_fd_sc_hd__decap_3 FILLER_4_67 ();
 sky130_fd_sc_hd__fill_2 FILLER_4_70 ();
 sky130_fd_sc_hd__decap_3 FILLER_4_81 ();
 sky130_fd_sc_hd__decap_3 FILLER_4_9 ();
 sky130_fd_sc_hd__decap_3 FILLER_5_100 ();
 sky130_fd_sc_hd__decap_3 FILLER_5_103 ();
 sky130_fd_sc_hd__decap_3 FILLER_5_106 ();
 sky130_fd_sc_hd__decap_3 FILLER_5_109 ();
 sky130_fd_sc_hd__fill_1 FILLER_5_113 ();
 sky130_fd_sc_hd__fill_2 FILLER_5_12 ();
 sky130_fd_sc_hd__decap_3 FILLER_5_127 ();
 sky130_fd_sc_hd__decap_3 FILLER_5_130 ();
 sky130_fd_sc_hd__decap_3 FILLER_5_133 ();
 sky130_fd_sc_hd__decap_3 FILLER_5_136 ();
 sky130_fd_sc_hd__decap_3 FILLER_5_3 ();
 sky130_fd_sc_hd__decap_3 FILLER_5_40 ();
 sky130_fd_sc_hd__decap_3 FILLER_5_43 ();
 sky130_fd_sc_hd__decap_3 FILLER_5_46 ();
 sky130_fd_sc_hd__fill_1 FILLER_5_55 ();
 sky130_fd_sc_hd__decap_3 FILLER_5_57 ();
 sky130_fd_sc_hd__decap_3 FILLER_5_6 ();
 sky130_fd_sc_hd__decap_3 FILLER_5_60 ();
 sky130_fd_sc_hd__decap_3 FILLER_5_63 ();
 sky130_fd_sc_hd__decap_3 FILLER_5_66 ();
 sky130_fd_sc_hd__decap_3 FILLER_5_69 ();
 sky130_fd_sc_hd__fill_2 FILLER_5_72 ();
 sky130_fd_sc_hd__decap_3 FILLER_5_9 ();
 sky130_fd_sc_hd__decap_3 FILLER_5_94 ();
 sky130_fd_sc_hd__decap_3 FILLER_5_97 ();
 sky130_fd_sc_hd__decap_3 FILLER_6_102 ();
 sky130_fd_sc_hd__fill_2 FILLER_6_105 ();
 sky130_fd_sc_hd__decap_3 FILLER_6_11 ();
 sky130_fd_sc_hd__decap_3 FILLER_6_131 ();
 sky130_fd_sc_hd__decap_3 FILLER_6_134 ();
 sky130_fd_sc_hd__fill_2 FILLER_6_137 ();
 sky130_fd_sc_hd__decap_3 FILLER_6_14 ();
 sky130_fd_sc_hd__decap_3 FILLER_6_17 ();
 sky130_fd_sc_hd__decap_3 FILLER_6_20 ();
 sky130_fd_sc_hd__decap_3 FILLER_6_23 ();
 sky130_fd_sc_hd__fill_2 FILLER_6_26 ();
 sky130_fd_sc_hd__decap_3 FILLER_6_29 ();
 sky130_fd_sc_hd__decap_3 FILLER_6_32 ();
 sky130_fd_sc_hd__decap_3 FILLER_6_55 ();
 sky130_fd_sc_hd__decap_3 FILLER_6_58 ();
 sky130_fd_sc_hd__decap_3 FILLER_6_61 ();
 sky130_fd_sc_hd__decap_3 FILLER_6_64 ();
 sky130_fd_sc_hd__decap_3 FILLER_6_67 ();
 sky130_fd_sc_hd__decap_3 FILLER_6_70 ();
 sky130_fd_sc_hd__fill_1 FILLER_6_73 ();
 sky130_fd_sc_hd__decap_3 FILLER_6_78 ();
 sky130_fd_sc_hd__decap_3 FILLER_6_81 ();
 sky130_fd_sc_hd__decap_3 FILLER_7_102 ();
 sky130_fd_sc_hd__decap_3 FILLER_7_126 ();
 sky130_fd_sc_hd__decap_3 FILLER_7_129 ();
 sky130_fd_sc_hd__decap_3 FILLER_7_132 ();
 sky130_fd_sc_hd__decap_3 FILLER_7_135 ();
 sky130_fd_sc_hd__fill_1 FILLER_7_138 ();
 sky130_fd_sc_hd__decap_3 FILLER_7_18 ();
 sky130_fd_sc_hd__decap_3 FILLER_7_21 ();
 sky130_fd_sc_hd__decap_3 FILLER_7_24 ();
 sky130_fd_sc_hd__decap_3 FILLER_7_27 ();
 sky130_fd_sc_hd__decap_3 FILLER_7_30 ();
 sky130_fd_sc_hd__fill_2 FILLER_7_33 ();
 sky130_fd_sc_hd__decap_3 FILLER_7_41 ();
 sky130_fd_sc_hd__decap_3 FILLER_7_44 ();
 sky130_fd_sc_hd__decap_3 FILLER_7_47 ();
 sky130_fd_sc_hd__decap_3 FILLER_7_50 ();
 sky130_fd_sc_hd__decap_3 FILLER_7_53 ();
 sky130_fd_sc_hd__decap_3 FILLER_7_65 ();
 sky130_fd_sc_hd__fill_2 FILLER_7_68 ();
 sky130_fd_sc_hd__decap_3 FILLER_7_78 ();
 sky130_fd_sc_hd__decap_3 FILLER_7_81 ();
 sky130_fd_sc_hd__decap_3 FILLER_7_84 ();
 sky130_fd_sc_hd__decap_3 FILLER_7_87 ();
 sky130_fd_sc_hd__decap_3 FILLER_7_90 ();
 sky130_fd_sc_hd__decap_3 FILLER_7_93 ();
 sky130_fd_sc_hd__decap_3 FILLER_7_96 ();
 sky130_fd_sc_hd__decap_3 FILLER_7_99 ();
 sky130_fd_sc_hd__decap_3 FILLER_8_100 ();
 sky130_fd_sc_hd__decap_3 FILLER_8_103 ();
 sky130_fd_sc_hd__decap_3 FILLER_8_106 ();
 sky130_fd_sc_hd__decap_3 FILLER_8_109 ();
 sky130_fd_sc_hd__decap_3 FILLER_8_112 ();
 sky130_fd_sc_hd__fill_1 FILLER_8_115 ();
 sky130_fd_sc_hd__decap_3 FILLER_8_126 ();
 sky130_fd_sc_hd__decap_3 FILLER_8_129 ();
 sky130_fd_sc_hd__decap_3 FILLER_8_132 ();
 sky130_fd_sc_hd__decap_3 FILLER_8_135 ();
 sky130_fd_sc_hd__fill_1 FILLER_8_138 ();
 sky130_fd_sc_hd__decap_3 FILLER_8_18 ();
 sky130_fd_sc_hd__decap_3 FILLER_8_21 ();
 sky130_fd_sc_hd__decap_3 FILLER_8_24 ();
 sky130_fd_sc_hd__fill_1 FILLER_8_27 ();
 sky130_fd_sc_hd__fill_2 FILLER_8_29 ();
 sky130_fd_sc_hd__fill_2 FILLER_8_3 ();
 sky130_fd_sc_hd__decap_3 FILLER_8_46 ();
 sky130_fd_sc_hd__decap_3 FILLER_8_49 ();
 sky130_fd_sc_hd__decap_3 FILLER_8_52 ();
 sky130_fd_sc_hd__fill_1 FILLER_8_55 ();
 sky130_fd_sc_hd__decap_3 FILLER_8_73 ();
 sky130_fd_sc_hd__decap_3 FILLER_8_76 ();
 sky130_fd_sc_hd__decap_3 FILLER_8_79 ();
 sky130_fd_sc_hd__fill_2 FILLER_8_82 ();
 sky130_fd_sc_hd__decap_3 FILLER_8_85 ();
 sky130_fd_sc_hd__decap_3 FILLER_8_88 ();
 sky130_fd_sc_hd__decap_3 FILLER_8_91 ();
 sky130_fd_sc_hd__decap_3 FILLER_8_94 ();
 sky130_fd_sc_hd__decap_3 FILLER_8_97 ();
 sky130_fd_sc_hd__decap_3 FILLER_9_100 ();
 sky130_fd_sc_hd__decap_3 FILLER_9_103 ();
 sky130_fd_sc_hd__decap_3 FILLER_9_106 ();
 sky130_fd_sc_hd__decap_3 FILLER_9_109 ();
 sky130_fd_sc_hd__fill_1 FILLER_9_113 ();
 sky130_fd_sc_hd__decap_3 FILLER_9_122 ();
 sky130_fd_sc_hd__decap_3 FILLER_9_125 ();
 sky130_fd_sc_hd__decap_3 FILLER_9_128 ();
 sky130_fd_sc_hd__decap_3 FILLER_9_131 ();
 sky130_fd_sc_hd__decap_3 FILLER_9_134 ();
 sky130_fd_sc_hd__fill_2 FILLER_9_137 ();
 sky130_fd_sc_hd__decap_3 FILLER_9_21 ();
 sky130_fd_sc_hd__decap_3 FILLER_9_24 ();
 sky130_fd_sc_hd__decap_3 FILLER_9_27 ();
 sky130_fd_sc_hd__fill_1 FILLER_9_3 ();
 sky130_fd_sc_hd__decap_3 FILLER_9_30 ();
 sky130_fd_sc_hd__fill_1 FILLER_9_33 ();
 sky130_fd_sc_hd__decap_3 FILLER_9_57 ();
 sky130_fd_sc_hd__decap_3 FILLER_9_60 ();
 sky130_fd_sc_hd__decap_3 FILLER_9_63 ();
 sky130_fd_sc_hd__decap_3 FILLER_9_66 ();
 sky130_fd_sc_hd__decap_3 FILLER_9_69 ();
 sky130_fd_sc_hd__decap_3 FILLER_9_72 ();
 sky130_fd_sc_hd__decap_3 FILLER_9_75 ();
 sky130_fd_sc_hd__decap_3 FILLER_9_78 ();
 sky130_fd_sc_hd__decap_3 FILLER_9_81 ();
 sky130_fd_sc_hd__decap_3 FILLER_9_91 ();
 sky130_fd_sc_hd__decap_3 FILLER_9_94 ();
 sky130_fd_sc_hd__decap_3 FILLER_9_97 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_0_Left_24 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_0_Right_0 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_10_Left_34 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_10_Right_10 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_11_Left_35 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_11_Right_11 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_12_Left_36 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_12_Right_12 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_13_Left_37 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_13_Right_13 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_14_Left_38 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_14_Right_14 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_15_Left_39 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_15_Right_15 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_16_Left_40 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_16_Right_16 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_17_Left_41 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_17_Right_17 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_18_Left_42 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_18_Right_18 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_19_Left_43 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_19_Right_19 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_1_Left_25 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_1_Right_1 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_20_Left_44 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_20_Right_20 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_21_Left_45 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_21_Right_21 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_22_Left_46 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_22_Right_22 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_23_Left_47 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_23_Right_23 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_2_Left_26 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_2_Right_2 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_3_Left_27 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_3_Right_3 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_4_Left_28 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_4_Right_4 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_5_Left_29 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_5_Right_5 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_6_Left_30 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_6_Right_6 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_7_Left_31 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_7_Right_7 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_8_Left_32 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_8_Right_8 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_9_Left_33 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_9_Right_9 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_48 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_49 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_50 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_51 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_70 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_71 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_11_72 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_11_73 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_12_74 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_12_75 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_13_76 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_13_77 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_14_78 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_14_79 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_15_80 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_15_81 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_16_82 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_16_83 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_17_84 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_17_85 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_18_86 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_18_87 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_19_88 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_19_89 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_1_52 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_1_53 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_20_90 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_20_91 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_21_92 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_21_93 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_22_94 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_22_95 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_23_96 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_23_97 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_23_98 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_23_99 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_54 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_55 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_3_56 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_3_57 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_58 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_59 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_5_60 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_5_61 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_62 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_63 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_7_64 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_7_65 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_66 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_67 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_9_68 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_9_69 ();
 sky130_fd_sc_hd__inv_2 _093_ (.A(\alu.a_shift[0] ),
    .Y(_071_));
 sky130_fd_sc_hd__inv_2 _094_ (.A(\alu.alu_sel_reg[0] ),
    .Y(_072_));
 sky130_fd_sc_hd__inv_2 _095_ (.A(\alu.sign_a ),
    .Y(_073_));
 sky130_fd_sc_hd__inv_2 _096_ (.A(\alu.bit_count[1] ),
    .Y(_074_));
 sky130_fd_sc_hd__inv_2 _097_ (.A(net12),
    .Y(_075_));
 sky130_fd_sc_hd__nor2_2 _098_ (.A(net14),
    .B(net13),
    .Y(_076_));
 sky130_fd_sc_hd__and2_2 _099_ (.A(net14),
    .B(\alu.bit_count[0] ),
    .X(_077_));
 sky130_fd_sc_hd__nand2_2 _100_ (.A(net14),
    .B(\alu.bit_count[0] ),
    .Y(_078_));
 sky130_fd_sc_hd__nor2_2 _101_ (.A(_074_),
    .B(_078_),
    .Y(_079_));
 sky130_fd_sc_hd__nand2_2 _102_ (.A(\alu.bit_count[1] ),
    .B(_077_),
    .Y(_080_));
 sky130_fd_sc_hd__nor2_2 _103_ (.A(net12),
    .B(_079_),
    .Y(_081_));
 sky130_fd_sc_hd__and2b_2 _104_ (.A_N(_076_),
    .B(_081_),
    .X(_000_));
 sky130_fd_sc_hd__nor2_2 _105_ (.A(net12),
    .B(_080_),
    .Y(_001_));
 sky130_fd_sc_hd__inv_2 _106_ (.A(_001_),
    .Y(_082_));
 sky130_fd_sc_hd__a22o_2 _107_ (.A1(net18),
    .A2(_081_),
    .B1(_001_),
    .B2(\alu.result_reg[0] ),
    .X(_002_));
 sky130_fd_sc_hd__a22o_2 _108_ (.A1(net19),
    .A2(_081_),
    .B1(_001_),
    .B2(\alu.result_reg[1] ),
    .X(_003_));
 sky130_fd_sc_hd__or2_2 _109_ (.A(\alu.result_reg[2] ),
    .B(_080_),
    .X(_083_));
 sky130_fd_sc_hd__o211a_2 _110_ (.A1(net20),
    .A2(_079_),
    .B1(_083_),
    .C1(_075_),
    .X(_004_));
 sky130_fd_sc_hd__o211a_2 _111_ (.A1(\alu.a_shift[0] ),
    .A2(\alu.b_shift[0] ),
    .B1(\alu.alu_sel_reg[0] ),
    .C1(\alu.alu_sel_reg[1] ),
    .X(_084_));
 sky130_fd_sc_hd__nor2_2 _112_ (.A(\alu.alu_sel_reg[2] ),
    .B(\alu.alu_sel_reg[1] ),
    .Y(_085_));
 sky130_fd_sc_hd__or3b_2 _113_ (.A(\alu.alu_sel_reg[2] ),
    .B(\alu.alu_sel_reg[1] ),
    .C_N(\alu.alu_sel_reg[0] ),
    .X(_086_));
 sky130_fd_sc_hd__xor2_2 _114_ (.A(\alu.b_shift[0] ),
    .B(_086_),
    .X(_087_));
 sky130_fd_sc_hd__and4_2 _115_ (.A(\alu.a_shift[0] ),
    .B(\alu.alu_sel_reg[1] ),
    .C(_072_),
    .D(\alu.b_shift[0] ),
    .X(_088_));
 sky130_fd_sc_hd__o21bai_2 _116_ (.A1(_084_),
    .A2(_088_),
    .B1_N(\alu.alu_sel_reg[2] ),
    .Y(_089_));
 sky130_fd_sc_hd__o21a_2 _117_ (.A1(\alu.a_shift[0] ),
    .A2(_072_),
    .B1(\alu.alu_sel_reg[2] ),
    .X(_090_));
 sky130_fd_sc_hd__nand3_2 _118_ (.A(\alu.alu_sel_reg[2] ),
    .B(\alu.alu_sel_reg[1] ),
    .C(_072_),
    .Y(_091_));
 sky130_fd_sc_hd__nor2_2 _119_ (.A(\alu.bit_count[1] ),
    .B(\alu.bit_count[0] ),
    .Y(_092_));
 sky130_fd_sc_hd__or3b_2 _120_ (.A(_092_),
    .B(_091_),
    .C_N(\alu.previous_bit ),
    .X(_030_));
 sky130_fd_sc_hd__nand4_2 _121_ (.A(\alu.alu_sel_reg[2] ),
    .B(\alu.alu_sel_reg[1] ),
    .C(\alu.alu_sel_reg[0] ),
    .D(\alu.a_shift[1] ),
    .Y(_031_));
 sky130_fd_sc_hd__o211a_2 _122_ (.A1(\alu.alu_sel_reg[1] ),
    .A2(_090_),
    .B1(_030_),
    .C1(_031_),
    .X(_032_));
 sky130_fd_sc_hd__xnor2_2 _123_ (.A(\alu.a_shift[0] ),
    .B(_087_),
    .Y(_033_));
 sky130_fd_sc_hd__or4bb_2 _124_ (.A(\alu.alu_sel_reg[1] ),
    .B(\alu.alu_sel_reg[0] ),
    .C_N(_033_),
    .D_N(\alu.alu_sel_reg[2] ),
    .X(_034_));
 sky130_fd_sc_hd__xnor2_2 _125_ (.A(\alu.carry_reg ),
    .B(_033_),
    .Y(_035_));
 sky130_fd_sc_hd__a32o_2 _126_ (.A1(_089_),
    .A2(_032_),
    .A3(_034_),
    .B1(_035_),
    .B2(_085_),
    .X(_036_));
 sky130_fd_sc_hd__nor3_2 _127_ (.A(\alu.result_reg[1] ),
    .B(\alu.result_reg[0] ),
    .C(_083_),
    .Y(_037_));
 sky130_fd_sc_hd__a32o_2 _128_ (.A1(_075_),
    .A2(_036_),
    .A3(_037_),
    .B1(_081_),
    .B2(net23),
    .X(_005_));
 sky130_fd_sc_hd__a21bo_2 _129_ (.A1(_071_),
    .A2(_087_),
    .B1_N(\alu.carry_reg ),
    .X(_038_));
 sky130_fd_sc_hd__o21ai_2 _130_ (.A1(_071_),
    .A2(_087_),
    .B1(_038_),
    .Y(_039_));
 sky130_fd_sc_hd__o211a_2 _131_ (.A1(\alu.shift_carry ),
    .A2(_072_),
    .B1(\alu.alu_sel_reg[1] ),
    .C1(\alu.alu_sel_reg[2] ),
    .X(_040_));
 sky130_fd_sc_hd__a21o_2 _132_ (.A1(_085_),
    .A2(_039_),
    .B1(_040_),
    .X(_041_));
 sky130_fd_sc_hd__or2_2 _133_ (.A(\alu.a_shift[0] ),
    .B(_091_),
    .X(_042_));
 sky130_fd_sc_hd__a32o_2 _134_ (.A1(_001_),
    .A2(_041_),
    .A3(_042_),
    .B1(_081_),
    .B2(net15),
    .X(_006_));
 sky130_fd_sc_hd__o2bb2ai_2 _135_ (.A1_N(net17),
    .A2_N(_081_),
    .B1(_082_),
    .B2(_036_),
    .Y(_007_));
 sky130_fd_sc_hd__nand2_2 _136_ (.A(_073_),
    .B(_035_),
    .Y(_043_));
 sky130_fd_sc_hd__xnor2_2 _137_ (.A(\alu.sign_b ),
    .B(\alu.sign_a ),
    .Y(_044_));
 sky130_fd_sc_hd__xnor2_2 _138_ (.A(_072_),
    .B(_044_),
    .Y(_045_));
 sky130_fd_sc_hd__o2111a_2 _139_ (.A1(_073_),
    .A2(_035_),
    .B1(_045_),
    .C1(_001_),
    .D1(_085_),
    .X(_046_));
 sky130_fd_sc_hd__a22o_2 _140_ (.A1(net22),
    .A2(_081_),
    .B1(_043_),
    .B2(_046_),
    .X(_008_));
 sky130_fd_sc_hd__and2b_2 _141_ (.A_N(net14),
    .B(net13),
    .X(_047_));
 sky130_fd_sc_hd__and2_2 _142_ (.A(_075_),
    .B(_047_),
    .X(_048_));
 sky130_fd_sc_hd__a22o_2 _143_ (.A1(net14),
    .A2(\alu.a_shift[1] ),
    .B1(_076_),
    .B2(\alu.a_shift[0] ),
    .X(_049_));
 sky130_fd_sc_hd__a22o_2 _144_ (.A1(net1),
    .A2(_048_),
    .B1(_049_),
    .B2(_075_),
    .X(_009_));
 sky130_fd_sc_hd__a22o_2 _145_ (.A1(\alu.a_shift[1] ),
    .A2(_076_),
    .B1(_047_),
    .B2(net2),
    .X(_050_));
 sky130_fd_sc_hd__a21oi_2 _146_ (.A1(net14),
    .A2(\alu.a_shift[2] ),
    .B1(_050_),
    .Y(_051_));
 sky130_fd_sc_hd__nor2_2 _147_ (.A(net12),
    .B(_051_),
    .Y(_010_));
 sky130_fd_sc_hd__and3_2 _148_ (.A(net14),
    .B(\alu.a_shift[3] ),
    .C(_075_),
    .X(_052_));
 sky130_fd_sc_hd__and2_2 _149_ (.A(_075_),
    .B(_076_),
    .X(_053_));
 sky130_fd_sc_hd__a221o_2 _150_ (.A1(net3),
    .A2(_048_),
    .B1(_053_),
    .B2(\alu.a_shift[2] ),
    .C1(_052_),
    .X(_011_));
 sky130_fd_sc_hd__a22o_2 _151_ (.A1(net4),
    .A2(_048_),
    .B1(_053_),
    .B2(\alu.a_shift[3] ),
    .X(_012_));
 sky130_fd_sc_hd__a22o_2 _152_ (.A1(\alu.b_shift[0] ),
    .A2(_076_),
    .B1(_047_),
    .B2(net8),
    .X(_054_));
 sky130_fd_sc_hd__a21oi_2 _153_ (.A1(net14),
    .A2(\alu.b_shift[1] ),
    .B1(_054_),
    .Y(_055_));
 sky130_fd_sc_hd__nor2_2 _154_ (.A(net12),
    .B(_055_),
    .Y(_013_));
 sky130_fd_sc_hd__a22o_2 _155_ (.A1(\alu.b_shift[1] ),
    .A2(_076_),
    .B1(_047_),
    .B2(net9),
    .X(_056_));
 sky130_fd_sc_hd__a21oi_2 _156_ (.A1(net14),
    .A2(\alu.b_shift[2] ),
    .B1(_056_),
    .Y(_057_));
 sky130_fd_sc_hd__nor2_2 _157_ (.A(net12),
    .B(_057_),
    .Y(_014_));
 sky130_fd_sc_hd__a22o_2 _158_ (.A1(\alu.b_shift[2] ),
    .A2(_076_),
    .B1(_047_),
    .B2(net10),
    .X(_058_));
 sky130_fd_sc_hd__a21oi_2 _159_ (.A1(net14),
    .A2(\alu.b_shift[3] ),
    .B1(_058_),
    .Y(_059_));
 sky130_fd_sc_hd__nor2_2 _160_ (.A(net12),
    .B(_059_),
    .Y(_015_));
 sky130_fd_sc_hd__a22o_2 _161_ (.A1(net11),
    .A2(_048_),
    .B1(_053_),
    .B2(\alu.b_shift[3] ),
    .X(_016_));
 sky130_fd_sc_hd__nor2_2 _162_ (.A(net12),
    .B(_047_),
    .Y(_060_));
 sky130_fd_sc_hd__or2_2 _163_ (.A(net12),
    .B(_047_),
    .X(_061_));
 sky130_fd_sc_hd__a21oi_2 _164_ (.A1(net14),
    .A2(_092_),
    .B1(\alu.result_reg[0] ),
    .Y(_062_));
 sky130_fd_sc_hd__a311oi_2 _165_ (.A1(net14),
    .A2(_092_),
    .A3(_036_),
    .B1(_061_),
    .C1(_062_),
    .Y(_017_));
 sky130_fd_sc_hd__nand2_2 _166_ (.A(_074_),
    .B(_077_),
    .Y(_063_));
 sky130_fd_sc_hd__nand3_2 _167_ (.A(\alu.result_reg[1] ),
    .B(_060_),
    .C(_063_),
    .Y(_064_));
 sky130_fd_sc_hd__o31ai_2 _168_ (.A1(_036_),
    .A2(_061_),
    .A3(_063_),
    .B1(_064_),
    .Y(_018_));
 sky130_fd_sc_hd__and3b_2 _169_ (.A_N(\alu.bit_count[0] ),
    .B(\alu.bit_count[1] ),
    .C(net14),
    .X(_065_));
 sky130_fd_sc_hd__nor2_2 _170_ (.A(\alu.result_reg[2] ),
    .B(_065_),
    .Y(_066_));
 sky130_fd_sc_hd__a211oi_2 _171_ (.A1(_036_),
    .A2(_065_),
    .B1(_066_),
    .C1(_061_),
    .Y(_019_));
 sky130_fd_sc_hd__or3b_2 _172_ (.A(net14),
    .B(net6),
    .C_N(net13),
    .X(_067_));
 sky130_fd_sc_hd__nor3b_2 _173_ (.A(_067_),
    .B(net7),
    .C_N(net5),
    .Y(_068_));
 sky130_fd_sc_hd__a221o_2 _174_ (.A1(\alu.carry_reg ),
    .A2(_076_),
    .B1(_039_),
    .B2(net14),
    .C1(_068_),
    .X(_069_));
 sky130_fd_sc_hd__and2_2 _175_ (.A(_075_),
    .B(_069_),
    .X(_020_));
 sky130_fd_sc_hd__o211a_2 _176_ (.A1(net14),
    .A2(\alu.bit_count[0] ),
    .B1(_060_),
    .C1(_063_),
    .X(_021_));
 sky130_fd_sc_hd__a21oi_2 _177_ (.A1(_074_),
    .A2(_078_),
    .B1(_061_),
    .Y(_022_));
 sky130_fd_sc_hd__a22o_2 _178_ (.A1(net4),
    .A2(_048_),
    .B1(_060_),
    .B2(\alu.sign_a ),
    .X(_023_));
 sky130_fd_sc_hd__a22o_2 _179_ (.A1(net11),
    .A2(_048_),
    .B1(_060_),
    .B2(\alu.sign_b ),
    .X(_024_));
 sky130_fd_sc_hd__a22o_2 _180_ (.A1(net5),
    .A2(_048_),
    .B1(_060_),
    .B2(\alu.alu_sel_reg[0] ),
    .X(_025_));
 sky130_fd_sc_hd__o211a_2 _181_ (.A1(\alu.alu_sel_reg[1] ),
    .A2(_047_),
    .B1(_067_),
    .C1(_075_),
    .X(_026_));
 sky130_fd_sc_hd__a22o_2 _182_ (.A1(net7),
    .A2(_048_),
    .B1(_060_),
    .B2(\alu.alu_sel_reg[2] ),
    .X(_027_));
 sky130_fd_sc_hd__mux2_1 _183_ (.A0(\alu.previous_bit ),
    .A1(\alu.a_shift[0] ),
    .S(net14),
    .X(_070_));
 sky130_fd_sc_hd__and2_2 _184_ (.A(_060_),
    .B(_070_),
    .X(_028_));
 sky130_fd_sc_hd__a22o_2 _185_ (.A1(net1),
    .A2(_048_),
    .B1(_060_),
    .B2(\alu.shift_carry ),
    .X(_029_));
 sky130_fd_sc_hd__dfxtp_2 _186_ (.CLK(clknet_2_2__leaf_clk),
    .D(_000_),
    .Q(net14));
 sky130_fd_sc_hd__dfxtp_2 _187_ (.CLK(clknet_2_3__leaf_clk),
    .D(_001_),
    .Q(net16));
 sky130_fd_sc_hd__dfxtp_2 _188_ (.CLK(clknet_2_3__leaf_clk),
    .D(_002_),
    .Q(net18));
 sky130_fd_sc_hd__dfxtp_2 _189_ (.CLK(clknet_2_3__leaf_clk),
    .D(_003_),
    .Q(net19));
 sky130_fd_sc_hd__dfxtp_2 _190_ (.CLK(clknet_2_2__leaf_clk),
    .D(_004_),
    .Q(net20));
 sky130_fd_sc_hd__dfxtp_2 _191_ (.CLK(clknet_2_3__leaf_clk),
    .D(_005_),
    .Q(net23));
 sky130_fd_sc_hd__dfxtp_2 _192_ (.CLK(clknet_2_3__leaf_clk),
    .D(_006_),
    .Q(net15));
 sky130_fd_sc_hd__dfxtp_2 _193_ (.CLK(clknet_2_3__leaf_clk),
    .D(_007_),
    .Q(net17));
 sky130_fd_sc_hd__dfxtp_2 _194_ (.CLK(clknet_2_3__leaf_clk),
    .D(_008_),
    .Q(net22));
 sky130_fd_sc_hd__dfxtp_2 _195_ (.CLK(clknet_2_1__leaf_clk),
    .D(_009_),
    .Q(\alu.a_shift[0] ));
 sky130_fd_sc_hd__dfxtp_2 _196_ (.CLK(clknet_2_0__leaf_clk),
    .D(_010_),
    .Q(\alu.a_shift[1] ));
 sky130_fd_sc_hd__dfxtp_2 _197_ (.CLK(clknet_2_0__leaf_clk),
    .D(_011_),
    .Q(\alu.a_shift[2] ));
 sky130_fd_sc_hd__dfxtp_2 _198_ (.CLK(clknet_2_0__leaf_clk),
    .D(_012_),
    .Q(\alu.a_shift[3] ));
 sky130_fd_sc_hd__dfxtp_2 _199_ (.CLK(clknet_2_0__leaf_clk),
    .D(_013_),
    .Q(\alu.b_shift[0] ));
 sky130_fd_sc_hd__dfxtp_2 _200_ (.CLK(clknet_2_2__leaf_clk),
    .D(_014_),
    .Q(\alu.b_shift[1] ));
 sky130_fd_sc_hd__dfxtp_2 _201_ (.CLK(clknet_2_0__leaf_clk),
    .D(_015_),
    .Q(\alu.b_shift[2] ));
 sky130_fd_sc_hd__dfxtp_2 _202_ (.CLK(clknet_2_0__leaf_clk),
    .D(_016_),
    .Q(\alu.b_shift[3] ));
 sky130_fd_sc_hd__dfxtp_2 _203_ (.CLK(clknet_2_3__leaf_clk),
    .D(_017_),
    .Q(\alu.result_reg[0] ));
 sky130_fd_sc_hd__dfxtp_2 _204_ (.CLK(clknet_2_3__leaf_clk),
    .D(_018_),
    .Q(\alu.result_reg[1] ));
 sky130_fd_sc_hd__dfxtp_2 _205_ (.CLK(clknet_2_2__leaf_clk),
    .D(_019_),
    .Q(\alu.result_reg[2] ));
 sky130_fd_sc_hd__dfxtp_2 _206_ (.CLK(clknet_2_1__leaf_clk),
    .D(_020_),
    .Q(\alu.carry_reg ));
 sky130_fd_sc_hd__dfxtp_2 _207_ (.CLK(clknet_2_2__leaf_clk),
    .D(_021_),
    .Q(\alu.bit_count[0] ));
 sky130_fd_sc_hd__dfxtp_2 _208_ (.CLK(clknet_2_2__leaf_clk),
    .D(_022_),
    .Q(\alu.bit_count[1] ));
 sky130_fd_sc_hd__dfxtp_2 _209_ (.CLK(clknet_2_0__leaf_clk),
    .D(_023_),
    .Q(\alu.sign_a ));
 sky130_fd_sc_hd__dfxtp_2 _210_ (.CLK(clknet_2_0__leaf_clk),
    .D(_024_),
    .Q(\alu.sign_b ));
 sky130_fd_sc_hd__dfxtp_2 _211_ (.CLK(clknet_2_1__leaf_clk),
    .D(_025_),
    .Q(\alu.alu_sel_reg[0] ));
 sky130_fd_sc_hd__dfxtp_2 _212_ (.CLK(clknet_2_1__leaf_clk),
    .D(_026_),
    .Q(\alu.alu_sel_reg[1] ));
 sky130_fd_sc_hd__dfxtp_2 _213_ (.CLK(clknet_2_1__leaf_clk),
    .D(_027_),
    .Q(\alu.alu_sel_reg[2] ));
 sky130_fd_sc_hd__dfxtp_2 _214_ (.CLK(clknet_2_2__leaf_clk),
    .D(_028_),
    .Q(\alu.previous_bit ));
 sky130_fd_sc_hd__dfxtp_2 _215_ (.CLK(clknet_2_1__leaf_clk),
    .D(_029_),
    .Q(\alu.shift_carry ));
 sky130_fd_sc_hd__buf_2 _216_ (.A(net17),
    .X(net21));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_0_clk (.A(clk),
    .X(clknet_0_clk));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_2_0__f_clk (.A(clknet_0_clk),
    .X(clknet_2_0__leaf_clk));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_2_1__f_clk (.A(clknet_0_clk),
    .X(clknet_2_1__leaf_clk));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_2_2__f_clk (.A(clknet_0_clk),
    .X(clknet_2_2__leaf_clk));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_2_3__f_clk (.A(clknet_0_clk),
    .X(clknet_2_3__leaf_clk));
 sky130_fd_sc_hd__clkbuf_4 clkload0 (.A(clknet_2_0__leaf_clk));
 sky130_fd_sc_hd__clkinv_2 clkload1 (.A(clknet_2_1__leaf_clk));
 sky130_fd_sc_hd__clkbuf_8 clkload2 (.A(clknet_2_2__leaf_clk));
 sky130_fd_sc_hd__clkdlybuf4s25_1 input1 (.A(a_in[0]),
    .X(net1));
 sky130_fd_sc_hd__clkdlybuf4s25_1 input10 (.A(b_in[2]),
    .X(net10));
 sky130_fd_sc_hd__clkdlybuf4s25_1 input11 (.A(b_in[3]),
    .X(net11));
 sky130_fd_sc_hd__clkdlybuf4s25_1 input12 (.A(reset),
    .X(net12));
 sky130_fd_sc_hd__clkdlybuf4s25_1 input13 (.A(start),
    .X(net13));
 sky130_fd_sc_hd__clkdlybuf4s25_1 input2 (.A(a_in[1]),
    .X(net2));
 sky130_fd_sc_hd__clkdlybuf4s25_1 input3 (.A(a_in[2]),
    .X(net3));
 sky130_fd_sc_hd__clkdlybuf4s25_1 input4 (.A(a_in[3]),
    .X(net4));
 sky130_fd_sc_hd__clkdlybuf4s25_1 input5 (.A(alu_sel_in[0]),
    .X(net5));
 sky130_fd_sc_hd__clkdlybuf4s25_1 input6 (.A(alu_sel_in[1]),
    .X(net6));
 sky130_fd_sc_hd__clkdlybuf4s25_1 input7 (.A(alu_sel_in[2]),
    .X(net7));
 sky130_fd_sc_hd__clkdlybuf4s25_1 input8 (.A(b_in[0]),
    .X(net8));
 sky130_fd_sc_hd__clkdlybuf4s25_1 input9 (.A(b_in[1]),
    .X(net9));
 sky130_fd_sc_hd__clkdlybuf4s25_1 output14 (.A(net14),
    .X(busy));
 sky130_fd_sc_hd__clkdlybuf4s25_1 output15 (.A(net15),
    .X(c_out));
 sky130_fd_sc_hd__clkdlybuf4s25_1 output16 (.A(net16),
    .X(done));
 sky130_fd_sc_hd__clkdlybuf4s25_1 output17 (.A(net17),
    .X(n_out));
 sky130_fd_sc_hd__clkdlybuf4s25_1 output18 (.A(net18),
    .X(result_out[0]));
 sky130_fd_sc_hd__clkdlybuf4s25_1 output19 (.A(net19),
    .X(result_out[1]));
 sky130_fd_sc_hd__clkdlybuf4s25_1 output20 (.A(net20),
    .X(result_out[2]));
 sky130_fd_sc_hd__clkdlybuf4s25_1 output21 (.A(net21),
    .X(result_out[3]));
 sky130_fd_sc_hd__clkdlybuf4s25_1 output22 (.A(net22),
    .X(v_out));
 sky130_fd_sc_hd__clkdlybuf4s25_1 output23 (.A(net23),
    .X(z_out));
endmodule
