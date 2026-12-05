module ripple_carry_adder (c_out,
    cin,
    a,
    b,
    sum,
    VDD,
    VSS);
 output c_out;
 input cin;
 input [3:0] a;
 input [3:0] b;
 output [3:0] sum;
 inout VDD;
 inout VSS;

 wire \FA0/_0_ ;
 wire \FA0/_1_ ;
 wire \FA0/_2_ ;
 wire \FA1/_0_ ;
 wire \FA1/_1_ ;
 wire \FA1/_2_ ;
 wire \FA2/_0_ ;
 wire \FA2/_1_ ;
 wire \FA2/_2_ ;
 wire \FA3/_0_ ;
 wire \FA3/_1_ ;
 wire \FA3/_2_ ;
 wire [2:0] c;

 NAND2_X1 \FA0/_3_  (.A1(a[0]),
    .A2(cin),
    .ZN(\FA0/_0_ ));
 OAI21_X1 \FA0/_4_  (.A(b[0]),
    .B1(cin),
    .B2(a[0]),
    .ZN(\FA0/_1_ ));
 NAND2_X1 \FA0/_5_  (.A1(\FA0/_0_ ),
    .A2(\FA0/_1_ ),
    .ZN(c[0]));
 XNOR2_X1 \FA0/_6_  (.A(a[0]),
    .B(cin),
    .ZN(\FA0/_2_ ));
 XNOR2_X1 \FA0/_7_  (.A(b[0]),
    .B(\FA0/_2_ ),
    .ZN(sum[0]));
 NAND2_X1 \FA1/_3_  (.A1(a[1]),
    .A2(c[0]),
    .ZN(\FA1/_0_ ));
 OAI21_X1 \FA1/_4_  (.A(b[1]),
    .B1(c[0]),
    .B2(a[1]),
    .ZN(\FA1/_1_ ));
 NAND2_X1 \FA1/_5_  (.A1(\FA1/_0_ ),
    .A2(\FA1/_1_ ),
    .ZN(c[1]));
 XNOR2_X1 \FA1/_6_  (.A(a[1]),
    .B(c[0]),
    .ZN(\FA1/_2_ ));
 XNOR2_X1 \FA1/_7_  (.A(b[1]),
    .B(\FA1/_2_ ),
    .ZN(sum[1]));
 NAND2_X1 \FA2/_3_  (.A1(a[2]),
    .A2(c[1]),
    .ZN(\FA2/_0_ ));
 OAI21_X1 \FA2/_4_  (.A(b[2]),
    .B1(c[1]),
    .B2(a[2]),
    .ZN(\FA2/_1_ ));
 NAND2_X1 \FA2/_5_  (.A1(\FA2/_0_ ),
    .A2(\FA2/_1_ ),
    .ZN(c[2]));
 XNOR2_X1 \FA2/_6_  (.A(a[2]),
    .B(c[1]),
    .ZN(\FA2/_2_ ));
 XNOR2_X1 \FA2/_7_  (.A(b[2]),
    .B(\FA2/_2_ ),
    .ZN(sum[2]));
 NAND2_X1 \FA3/_3_  (.A1(a[3]),
    .A2(c[2]),
    .ZN(\FA3/_0_ ));
 OAI21_X1 \FA3/_4_  (.A(b[3]),
    .B1(c[2]),
    .B2(a[3]),
    .ZN(\FA3/_1_ ));
 NAND2_X1 \FA3/_5_  (.A1(\FA3/_0_ ),
    .A2(\FA3/_1_ ),
    .ZN(c_out));
 XNOR2_X1 \FA3/_6_  (.A(a[3]),
    .B(c[2]),
    .ZN(\FA3/_2_ ));
 XNOR2_X1 \FA3/_7_  (.A(b[3]),
    .B(\FA3/_2_ ),
    .ZN(sum[3]));
 TAPCELL_X1 PHY_EDGE_ROW_0_Left_25 ();
 TAPCELL_X1 PHY_EDGE_ROW_0_Right_0 ();
 TAPCELL_X1 PHY_EDGE_ROW_10_Left_35 ();
 TAPCELL_X1 PHY_EDGE_ROW_10_Right_10 ();
 TAPCELL_X1 PHY_EDGE_ROW_11_Left_36 ();
 TAPCELL_X1 PHY_EDGE_ROW_11_Right_11 ();
 TAPCELL_X1 PHY_EDGE_ROW_12_Left_37 ();
 TAPCELL_X1 PHY_EDGE_ROW_12_Right_12 ();
 TAPCELL_X1 PHY_EDGE_ROW_13_Left_38 ();
 TAPCELL_X1 PHY_EDGE_ROW_13_Right_13 ();
 TAPCELL_X1 PHY_EDGE_ROW_14_Left_39 ();
 TAPCELL_X1 PHY_EDGE_ROW_14_Right_14 ();
 TAPCELL_X1 PHY_EDGE_ROW_15_Left_40 ();
 TAPCELL_X1 PHY_EDGE_ROW_15_Right_15 ();
 TAPCELL_X1 PHY_EDGE_ROW_16_Left_41 ();
 TAPCELL_X1 PHY_EDGE_ROW_16_Right_16 ();
 TAPCELL_X1 PHY_EDGE_ROW_17_Left_42 ();
 TAPCELL_X1 PHY_EDGE_ROW_17_Right_17 ();
 TAPCELL_X1 PHY_EDGE_ROW_18_Left_43 ();
 TAPCELL_X1 PHY_EDGE_ROW_18_Right_18 ();
 TAPCELL_X1 PHY_EDGE_ROW_19_Left_44 ();
 TAPCELL_X1 PHY_EDGE_ROW_19_Right_19 ();
 TAPCELL_X1 PHY_EDGE_ROW_1_Left_26 ();
 TAPCELL_X1 PHY_EDGE_ROW_1_Right_1 ();
 TAPCELL_X1 PHY_EDGE_ROW_20_Left_45 ();
 TAPCELL_X1 PHY_EDGE_ROW_20_Right_20 ();
 TAPCELL_X1 PHY_EDGE_ROW_21_Left_46 ();
 TAPCELL_X1 PHY_EDGE_ROW_21_Right_21 ();
 TAPCELL_X1 PHY_EDGE_ROW_22_Left_47 ();
 TAPCELL_X1 PHY_EDGE_ROW_22_Right_22 ();
 TAPCELL_X1 PHY_EDGE_ROW_23_Left_48 ();
 TAPCELL_X1 PHY_EDGE_ROW_23_Right_23 ();
 TAPCELL_X1 PHY_EDGE_ROW_24_Left_49 ();
 TAPCELL_X1 PHY_EDGE_ROW_24_Right_24 ();
 TAPCELL_X1 PHY_EDGE_ROW_2_Left_27 ();
 TAPCELL_X1 PHY_EDGE_ROW_2_Right_2 ();
 TAPCELL_X1 PHY_EDGE_ROW_3_Left_28 ();
 TAPCELL_X1 PHY_EDGE_ROW_3_Right_3 ();
 TAPCELL_X1 PHY_EDGE_ROW_4_Left_29 ();
 TAPCELL_X1 PHY_EDGE_ROW_4_Right_4 ();
 TAPCELL_X1 PHY_EDGE_ROW_5_Left_30 ();
 TAPCELL_X1 PHY_EDGE_ROW_5_Right_5 ();
 TAPCELL_X1 PHY_EDGE_ROW_6_Left_31 ();
 TAPCELL_X1 PHY_EDGE_ROW_6_Right_6 ();
 TAPCELL_X1 PHY_EDGE_ROW_7_Left_32 ();
 TAPCELL_X1 PHY_EDGE_ROW_7_Right_7 ();
 TAPCELL_X1 PHY_EDGE_ROW_8_Left_33 ();
 TAPCELL_X1 PHY_EDGE_ROW_8_Right_8 ();
 TAPCELL_X1 PHY_EDGE_ROW_9_Left_34 ();
 TAPCELL_X1 PHY_EDGE_ROW_9_Right_9 ();
endmodule
