module counter (clk,
    en,
    rst_n,
    up,
    wrap,
    count,
    VPWR,
    VGND);
 input clk;
 input en;
 input rst_n;
 input up;
 output wrap;
 output [7:0] count;
 inout VPWR;
 inout VGND;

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

 sky130_fd_sc_hd__inv_2 _047_ (.A(count[0]),
    .Y(_009_));
 sky130_fd_sc_hd__inv_2 _048_ (.A(up),
    .Y(_010_));
 sky130_fd_sc_hd__inv_2 _049_ (.A(en),
    .Y(_011_));
 sky130_fd_sc_hd__or3_2 _050_ (.A(count[5]),
    .B(count[4]),
    .C(count[7]),
    .X(_012_));
 sky130_fd_sc_hd__nor2_2 _051_ (.A(count[6]),
    .B(up),
    .Y(_013_));
 sky130_fd_sc_hd__or4_2 _052_ (.A(count[0]),
    .B(count[3]),
    .C(count[6]),
    .D(up),
    .X(_014_));
 sky130_fd_sc_hd__nor4_2 _053_ (.A(count[1]),
    .B(count[2]),
    .C(_012_),
    .D(_014_),
    .Y(_015_));
 sky130_fd_sc_hd__and3_2 _054_ (.A(count[5]),
    .B(count[4]),
    .C(count[7]),
    .X(_016_));
 sky130_fd_sc_hd__and2_2 _055_ (.A(count[6]),
    .B(up),
    .X(_017_));
 sky130_fd_sc_hd__and4_2 _056_ (.A(count[0]),
    .B(count[1]),
    .C(count[2]),
    .D(count[3]),
    .X(_018_));
 sky130_fd_sc_hd__and3_2 _057_ (.A(_016_),
    .B(_017_),
    .C(_018_),
    .X(_019_));
 sky130_fd_sc_hd__o21a_2 _058_ (.A1(_015_),
    .A2(_019_),
    .B1(en),
    .X(_000_));
 sky130_fd_sc_hd__xor2_2 _059_ (.A(count[0]),
    .B(en),
    .X(_001_));
 sky130_fd_sc_hd__nand2b_2 _060_ (.A_N(up),
    .B(count[1]),
    .Y(_020_));
 sky130_fd_sc_hd__xor2_2 _061_ (.A(count[1]),
    .B(up),
    .X(_021_));
 sky130_fd_sc_hd__xnor2_2 _062_ (.A(count[0]),
    .B(_021_),
    .Y(_022_));
 sky130_fd_sc_hd__mux2_1 _063_ (.A0(count[1]),
    .A1(_022_),
    .S(en),
    .X(_002_));
 sky130_fd_sc_hd__o21a_2 _064_ (.A1(_009_),
    .A2(_021_),
    .B1(_020_),
    .X(_023_));
 sky130_fd_sc_hd__xor2_2 _065_ (.A(count[2]),
    .B(up),
    .X(_024_));
 sky130_fd_sc_hd__nor2_2 _066_ (.A(_023_),
    .B(_024_),
    .Y(_025_));
 sky130_fd_sc_hd__a21o_2 _067_ (.A1(_023_),
    .A2(_024_),
    .B1(_011_),
    .X(_026_));
 sky130_fd_sc_hd__a2bb2o_2 _068_ (.A1_N(_025_),
    .A2_N(_026_),
    .B1(count[2]),
    .B2(_011_),
    .X(_003_));
 sky130_fd_sc_hd__xnor2_2 _069_ (.A(count[3]),
    .B(up),
    .Y(_027_));
 sky130_fd_sc_hd__inv_2 _070_ (.A(_027_),
    .Y(_028_));
 sky130_fd_sc_hd__a21oi_2 _071_ (.A1(count[2]),
    .A2(_010_),
    .B1(_025_),
    .Y(_029_));
 sky130_fd_sc_hd__xnor2_2 _072_ (.A(_027_),
    .B(_029_),
    .Y(_030_));
 sky130_fd_sc_hd__mux2_1 _073_ (.A0(count[3]),
    .A1(_030_),
    .S(en),
    .X(_004_));
 sky130_fd_sc_hd__o21ai_2 _074_ (.A1(count[2]),
    .A2(count[3]),
    .B1(_010_),
    .Y(_031_));
 sky130_fd_sc_hd__o31ai_2 _075_ (.A1(_023_),
    .A2(_024_),
    .A3(_028_),
    .B1(_031_),
    .Y(_032_));
 sky130_fd_sc_hd__nor2_2 _076_ (.A(count[4]),
    .B(_010_),
    .Y(_033_));
 sky130_fd_sc_hd__and2_2 _077_ (.A(count[4]),
    .B(_010_),
    .X(_034_));
 sky130_fd_sc_hd__nor2_2 _078_ (.A(_033_),
    .B(_034_),
    .Y(_035_));
 sky130_fd_sc_hd__xor2_2 _079_ (.A(_032_),
    .B(_035_),
    .X(_036_));
 sky130_fd_sc_hd__mux2_1 _080_ (.A0(count[4]),
    .A1(_036_),
    .S(en),
    .X(_005_));
 sky130_fd_sc_hd__xnor2_2 _081_ (.A(count[5]),
    .B(up),
    .Y(_037_));
 sky130_fd_sc_hd__a21oi_2 _082_ (.A1(_032_),
    .A2(_035_),
    .B1(_034_),
    .Y(_038_));
 sky130_fd_sc_hd__xnor2_2 _083_ (.A(_037_),
    .B(_038_),
    .Y(_039_));
 sky130_fd_sc_hd__mux2_1 _084_ (.A0(count[5]),
    .A1(_039_),
    .S(en),
    .X(_006_));
 sky130_fd_sc_hd__nor2_2 _085_ (.A(count[6]),
    .B(en),
    .Y(_040_));
 sky130_fd_sc_hd__o21a_2 _086_ (.A1(count[5]),
    .A2(count[4]),
    .B1(_010_),
    .X(_041_));
 sky130_fd_sc_hd__a31oi_2 _087_ (.A1(_032_),
    .A2(_035_),
    .A3(_037_),
    .B1(_041_),
    .Y(_042_));
 sky130_fd_sc_hd__nor2_2 _088_ (.A(_013_),
    .B(_017_),
    .Y(_043_));
 sky130_fd_sc_hd__xnor2_2 _089_ (.A(_042_),
    .B(_043_),
    .Y(_044_));
 sky130_fd_sc_hd__a21oi_2 _090_ (.A1(en),
    .A2(_044_),
    .B1(_040_),
    .Y(_007_));
 sky130_fd_sc_hd__a311o_2 _091_ (.A1(_032_),
    .A2(_035_),
    .A3(_037_),
    .B1(_041_),
    .C1(_013_),
    .X(_045_));
 sky130_fd_sc_hd__o211a_2 _092_ (.A1(_017_),
    .A2(_042_),
    .B1(_045_),
    .C1(en),
    .X(_046_));
 sky130_fd_sc_hd__xor2_2 _093_ (.A(count[7]),
    .B(_046_),
    .X(_008_));
 sky130_fd_sc_hd__dfrtp_2 _094_ (.CLK(clk),
    .D(_001_),
    .RESET_B(rst_n),
    .Q(count[0]));
 sky130_fd_sc_hd__dfrtp_2 _095_ (.CLK(clk),
    .D(_002_),
    .RESET_B(rst_n),
    .Q(count[1]));
 sky130_fd_sc_hd__dfrtp_2 _096_ (.CLK(clk),
    .D(_003_),
    .RESET_B(rst_n),
    .Q(count[2]));
 sky130_fd_sc_hd__dfrtp_2 _097_ (.CLK(clk),
    .D(_004_),
    .RESET_B(rst_n),
    .Q(count[3]));
 sky130_fd_sc_hd__dfrtp_2 _098_ (.CLK(clk),
    .D(_005_),
    .RESET_B(rst_n),
    .Q(count[4]));
 sky130_fd_sc_hd__dfrtp_2 _099_ (.CLK(clk),
    .D(_006_),
    .RESET_B(rst_n),
    .Q(count[5]));
 sky130_fd_sc_hd__dfrtp_2 _100_ (.CLK(clk),
    .D(_007_),
    .RESET_B(rst_n),
    .Q(count[6]));
 sky130_fd_sc_hd__dfrtp_2 _101_ (.CLK(clk),
    .D(_008_),
    .RESET_B(rst_n),
    .Q(count[7]));
 sky130_fd_sc_hd__dfrtp_2 _102_ (.CLK(clk),
    .D(_000_),
    .RESET_B(rst_n),
    .Q(wrap));
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_0_Right_0 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_1_Right_1 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_2_Right_2 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_3_Right_3 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_4_Right_4 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_5_Right_5 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_6_Right_6 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_7_Right_7 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_8_Right_8 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_9_Right_9 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_10_Right_10 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_11_Right_11 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_12_Right_12 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_13_Right_13 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_0_Left_14 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_1_Left_15 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_2_Left_16 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_3_Left_17 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_4_Left_18 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_5_Left_19 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_6_Left_20 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_7_Left_21 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_8_Left_22 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_9_Left_23 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_10_Left_24 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_11_Left_25 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_12_Left_26 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_13_Left_27 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_28 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_29 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_30 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_1_31 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_32 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_33 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_3_34 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_35 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_36 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_5_37 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_38 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_39 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_7_40 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_41 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_42 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_9_43 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_44 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_45 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_11_46 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_12_47 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_12_48 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_13_49 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_13_50 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_13_51 ();
endmodule
