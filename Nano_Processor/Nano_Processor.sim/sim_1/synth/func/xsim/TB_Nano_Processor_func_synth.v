// Copyright 1986-2018 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2018.2 (win64) Build 2258646 Thu Jun 14 20:03:12 MDT 2018
// Date        : Mon May 19 04:02:08 2025
// Host        : Shazan running 64-bit major release  (build 9200)
// Command     : write_verilog -mode funcsim -nolib -force -file {C:/Users/ASUS/Desktop/Nano Processor/Nano Processor/Nano
//               Processor.sim/sim_1/synth/func/xsim/TB_Nano_Processor_func_synth.v}
// Design      : Nano_Processor
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a35tcpg236-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module D_FF
   (\Q_reg[0] ,
    Select_Reg,
    Q_reg_0,
    Q_reg_1,
    Output_3bit_Adder,
    HA0_S,
    Q_reg_2,
    CLK,
    Q_reg_3,
    Q_reg_4);
  output \Q_reg[0] ;
  output [2:0]Select_Reg;
  output Q_reg_0;
  output Q_reg_1;
  output [0:0]Output_3bit_Adder;
  output HA0_S;
  input Q_reg_2;
  input CLK;
  input Q_reg_3;
  input Q_reg_4;

  wire CLK;
  wire HA0_S;
  wire [0:0]Output_3bit_Adder;
  wire \Q_reg[0] ;
  wire Q_reg_0;
  wire Q_reg_1;
  wire Q_reg_2;
  wire Q_reg_3;
  wire Q_reg_4;
  wire [2:0]Select_Reg;

  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT3 #(
    .INIT(8'h06)) 
    \Q[3]_i_1 
       (.I0(\Q_reg[0] ),
        .I1(Q_reg_3),
        .I2(Q_reg_4),
        .O(Select_Reg[1]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT3 #(
    .INIT(8'h09)) 
    \Q[3]_i_1__0 
       (.I0(\Q_reg[0] ),
        .I1(Q_reg_3),
        .I2(Q_reg_4),
        .O(Select_Reg[0]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT3 #(
    .INIT(8'h20)) 
    \Q[3]_i_1__1 
       (.I0(\Q_reg[0] ),
        .I1(Q_reg_3),
        .I2(Q_reg_4),
        .O(Select_Reg[2]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT2 #(
    .INIT(4'h6)) 
    Q_i_5__1
       (.I0(\Q_reg[0] ),
        .I1(Q_reg_3),
        .O(Q_reg_1));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT3 #(
    .INIT(8'h78)) 
    Q_i_6__0
       (.I0(\Q_reg[0] ),
        .I1(Q_reg_3),
        .I2(Q_reg_4),
        .O(Output_3bit_Adder));
  LUT1 #(
    .INIT(2'h1)) 
    Q_i_7
       (.I0(\Q_reg[0] ),
        .O(HA0_S));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT3 #(
    .INIT(8'h2F)) 
    Q_i_9
       (.I0(\Q_reg[0] ),
        .I1(Q_reg_3),
        .I2(Q_reg_4),
        .O(Q_reg_0));
  FDRE #(
    .INIT(1'b0)) 
    Q_reg
       (.C(CLK),
        .CE(1'b1),
        .D(Q_reg_2),
        .Q(\Q_reg[0] ),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "D_FF" *) 
module D_FF_2
   (\Q_reg[0] ,
    HA0_S,
    ADD_SUB_sele,
    \Q_reg[3] ,
    Q_reg_0,
    CLK,
    Output_8_4bit_MUX_2,
    Q_reg_1,
    Q_reg_2,
    Output_8_4bit_MUX_1);
  output \Q_reg[0] ;
  output HA0_S;
  output ADD_SUB_sele;
  output \Q_reg[3] ;
  input Q_reg_0;
  input CLK;
  input [0:0]Output_8_4bit_MUX_2;
  input Q_reg_1;
  input Q_reg_2;
  input [0:0]Output_8_4bit_MUX_1;

  wire ADD_SUB_sele;
  wire CLK;
  wire HA0_S;
  wire [0:0]Output_8_4bit_MUX_1;
  wire [0:0]Output_8_4bit_MUX_2;
  wire \Q_reg[0] ;
  wire \Q_reg[3] ;
  wire Q_reg_0;
  wire Q_reg_1;
  wire Q_reg_2;

  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT3 #(
    .INIT(8'h02)) 
    \Flags_OBUF[2]_inst_i_3 
       (.I0(\Q_reg[0] ),
        .I1(Q_reg_1),
        .I2(Q_reg_2),
        .O(ADD_SUB_sele));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT5 #(
    .INIT(32'h5559AAA6)) 
    \Flags_OBUF[2]_inst_i_4 
       (.I0(Output_8_4bit_MUX_2),
        .I1(\Q_reg[0] ),
        .I2(Q_reg_1),
        .I3(Q_reg_2),
        .I4(Output_8_4bit_MUX_1),
        .O(HA0_S));
  LUT2 #(
    .INIT(4'hE)) 
    \Q[3]_i_7 
       (.I0(\Q_reg[0] ),
        .I1(Q_reg_2),
        .O(\Q_reg[3] ));
  FDRE #(
    .INIT(1'b0)) 
    Q_reg
       (.C(CLK),
        .CE(1'b1),
        .D(Q_reg_0),
        .Q(\Q_reg[0] ),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "D_FF" *) 
module D_FF_3
   (\Q_reg[0] ,
    \Q_reg[3] ,
    \Q_reg[3]_0 ,
    \Q_reg[3]_1 ,
    C1,
    \Q_reg[3]_2 ,
    Q_reg_0,
    Q_reg_1,
    \Q_reg[2] ,
    \Q_reg[0]_0 ,
    \Q_reg[1] ,
    Q_reg_2,
    \Q_reg[3]_3 ,
    \Q_reg[0]_1 ,
    \Q_reg[1]_0 ,
    \Q_reg[3]_4 ,
    \Q_reg[3]_5 ,
    D,
    CLK,
    Q_reg_3,
    Q_reg_4,
    Output_8_4bit_MUX_2,
    Output_8_4bit_MUX_1,
    Reset_IBUF,
    Sel,
    HA0_S,
    En_0,
    Q_reg_5,
    Output_3bit_Adder,
    Output_Add_Sub,
    Q_reg_6,
    Flags_OBUF,
    Q_reg_7,
    Q_reg_8,
    Q_reg_9);
  output \Q_reg[0] ;
  output \Q_reg[3] ;
  output \Q_reg[3]_0 ;
  output \Q_reg[3]_1 ;
  output C1;
  output \Q_reg[3]_2 ;
  output Q_reg_0;
  output Q_reg_1;
  output \Q_reg[2] ;
  output \Q_reg[0]_0 ;
  output \Q_reg[1] ;
  output Q_reg_2;
  output \Q_reg[3]_3 ;
  output \Q_reg[0]_1 ;
  output \Q_reg[1]_0 ;
  output \Q_reg[3]_4 ;
  output \Q_reg[3]_5 ;
  output [2:0]D;
  input CLK;
  input Q_reg_3;
  input Q_reg_4;
  input [0:0]Output_8_4bit_MUX_2;
  input [0:0]Output_8_4bit_MUX_1;
  input Reset_IBUF;
  input Sel;
  input HA0_S;
  input En_0;
  input Q_reg_5;
  input [0:0]Output_3bit_Adder;
  input [1:0]Output_Add_Sub;
  input Q_reg_6;
  input [0:0]Flags_OBUF;
  input Q_reg_7;
  input Q_reg_8;
  input Q_reg_9;

  wire [2:0]B;
  wire C1;
  wire CLK;
  wire [2:0]D;
  wire En_0;
  wire [0:0]Flags_OBUF;
  wire HA0_S;
  wire [3:0]Immediate_Value;
  wire Load_sele;
  wire [0:0]\MUX_8_way_4_bit_1/decoder_out ;
  wire [0:0]\MUX_8_way_4_bit_2/decoder_out ;
  wire [2:0]Output_2_3bit_MUX;
  wire [0:0]Output_3bit_Adder;
  wire [0:0]Output_8_4bit_MUX_1;
  wire [0:0]Output_8_4bit_MUX_2;
  wire [1:0]Output_Add_Sub;
  wire \Q[0]_i_2_n_0 ;
  wire \Q[0]_i_3_n_0 ;
  wire \Q[1]_i_2_n_0 ;
  wire \Q[1]_i_3_n_0 ;
  wire \Q[3]_i_3_n_0 ;
  wire \Q[3]_i_4_n_0 ;
  wire Q_i_1__1_n_0;
  wire Q_i_3__0_n_0;
  wire Q_i_3__1_n_0;
  wire Q_i_3_n_0;
  wire \Q_reg[0] ;
  wire \Q_reg[0]_0 ;
  wire \Q_reg[0]_1 ;
  wire \Q_reg[1] ;
  wire \Q_reg[1]_0 ;
  wire \Q_reg[2] ;
  wire \Q_reg[3] ;
  wire \Q_reg[3]_0 ;
  wire \Q_reg[3]_1 ;
  wire \Q_reg[3]_2 ;
  wire \Q_reg[3]_3 ;
  wire \Q_reg[3]_4 ;
  wire \Q_reg[3]_5 ;
  wire Q_reg_0;
  wire Q_reg_1;
  wire Q_reg_2;
  wire Q_reg_3;
  wire Q_reg_4;
  wire Q_reg_5;
  wire Q_reg_6;
  wire Q_reg_7;
  wire Q_reg_8;
  wire Q_reg_9;
  wire Reset_IBUF;
  wire Sel;

  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT3 #(
    .INIT(8'hFE)) 
    \Flags_OBUF[2]_inst_i_10 
       (.I0(\Q_reg[3]_1 ),
        .I1(\Q_reg[3]_0 ),
        .I2(\MUX_8_way_4_bit_1/decoder_out ),
        .O(\Q_reg[0]_0 ));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT3 #(
    .INIT(8'hFE)) 
    \Flags_OBUF[2]_inst_i_8 
       (.I0(\Q_reg[3]_2 ),
        .I1(\Q_reg[3] ),
        .I2(\MUX_8_way_4_bit_2/decoder_out ),
        .O(\Q_reg[0]_1 ));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT3 #(
    .INIT(8'hFE)) 
    \Flags_OBUF[3]_inst_i_11 
       (.I0(\Q_reg[3]_1 ),
        .I1(\Q_reg[3]_0 ),
        .I2(\MUX_8_way_4_bit_1/decoder_out ),
        .O(\Q_reg[3]_3 ));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT3 #(
    .INIT(8'hFE)) 
    \Flags_OBUF[3]_inst_i_13 
       (.I0(\Q_reg[3]_2 ),
        .I1(\Q_reg[3] ),
        .I2(\MUX_8_way_4_bit_2/decoder_out ),
        .O(\Q_reg[3]_5 ));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT3 #(
    .INIT(8'hFE)) 
    \Flags_OBUF[3]_inst_i_15 
       (.I0(\Q_reg[3]_2 ),
        .I1(\Q_reg[3] ),
        .I2(\MUX_8_way_4_bit_2/decoder_out ),
        .O(\Q_reg[1]_0 ));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT3 #(
    .INIT(8'hFE)) 
    \Flags_OBUF[3]_inst_i_17 
       (.I0(\Q_reg[3]_1 ),
        .I1(\Q_reg[3]_0 ),
        .I2(\MUX_8_way_4_bit_1/decoder_out ),
        .O(\Q_reg[1] ));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT3 #(
    .INIT(8'hFE)) 
    \Flags_OBUF[3]_inst_i_19 
       (.I0(\Q_reg[3]_2 ),
        .I1(\Q_reg[3] ),
        .I2(\MUX_8_way_4_bit_2/decoder_out ),
        .O(\Q_reg[3]_4 ));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT3 #(
    .INIT(8'hFE)) 
    \Flags_OBUF[3]_inst_i_21 
       (.I0(\Q_reg[3]_1 ),
        .I1(\Q_reg[3]_0 ),
        .I2(\MUX_8_way_4_bit_1/decoder_out ),
        .O(Q_reg_2));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT3 #(
    .INIT(8'h20)) 
    \Flags_OBUF[3]_inst_i_22 
       (.I0(\Q_reg[0] ),
        .I1(Q_reg_4),
        .I2(Q_reg_3),
        .O(\Q_reg[3]_1 ));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT3 #(
    .INIT(8'h42)) 
    \Flags_OBUF[3]_inst_i_23 
       (.I0(\Q_reg[0] ),
        .I1(Q_reg_4),
        .I2(Q_reg_3),
        .O(\Q_reg[3]_0 ));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT3 #(
    .INIT(8'h9D)) 
    \Flags_OBUF[3]_inst_i_24 
       (.I0(\Q_reg[0] ),
        .I1(Q_reg_4),
        .I2(Q_reg_3),
        .O(\MUX_8_way_4_bit_1/decoder_out ));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT2 #(
    .INIT(4'h4)) 
    \Flags_OBUF[3]_inst_i_25 
       (.I0(\Q_reg[0] ),
        .I1(Q_reg_4),
        .O(\Q_reg[3]_2 ));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT3 #(
    .INIT(8'h08)) 
    \Flags_OBUF[3]_inst_i_26 
       (.I0(\Q_reg[0] ),
        .I1(Q_reg_3),
        .I2(Q_reg_4),
        .O(\Q_reg[3] ));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT3 #(
    .INIT(8'hA7)) 
    \Flags_OBUF[3]_inst_i_27 
       (.I0(\Q_reg[0] ),
        .I1(Q_reg_3),
        .I2(Q_reg_4),
        .O(\MUX_8_way_4_bit_2/decoder_out ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT5 #(
    .INIT(32'hFF100010)) 
    \Flags_OBUF[3]_inst_i_5 
       (.I0(\Q_reg[0] ),
        .I1(Q_reg_3),
        .I2(Q_reg_4),
        .I3(Output_8_4bit_MUX_2),
        .I4(Output_8_4bit_MUX_1),
        .O(C1));
  LUT2 #(
    .INIT(4'h8)) 
    \Q[0]_i_1 
       (.I0(\Q[0]_i_2_n_0 ),
        .I1(\Q[0]_i_3_n_0 ),
        .O(D[0]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT4 #(
    .INIT(16'hF888)) 
    \Q[0]_i_2 
       (.I0(Immediate_Value[0]),
        .I1(Load_sele),
        .I2(Output_Add_Sub[0]),
        .I3(Q_reg_6),
        .O(\Q[0]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \Q[0]_i_3 
       (.I0(Load_sele),
        .I1(Q_reg_6),
        .O(\Q[0]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT3 #(
    .INIT(8'h04)) 
    \Q[0]_i_4 
       (.I0(\Q_reg[0] ),
        .I1(Q_reg_3),
        .I2(Q_reg_4),
        .O(Immediate_Value[0]));
  LUT2 #(
    .INIT(4'h8)) 
    \Q[1]_i_1 
       (.I0(\Q[1]_i_2_n_0 ),
        .I1(\Q[1]_i_3_n_0 ),
        .O(D[1]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT4 #(
    .INIT(16'hF888)) 
    \Q[1]_i_2 
       (.I0(Immediate_Value[3]),
        .I1(Load_sele),
        .I2(Output_Add_Sub[1]),
        .I3(Q_reg_6),
        .O(\Q[1]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \Q[1]_i_3 
       (.I0(Load_sele),
        .I1(Q_reg_6),
        .O(\Q[1]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \Q[2]_i_3 
       (.I0(Load_sele),
        .I1(Q_reg_6),
        .O(\Q_reg[2] ));
  LUT2 #(
    .INIT(4'h8)) 
    \Q[3]_i_2 
       (.I0(\Q[3]_i_3_n_0 ),
        .I1(\Q[3]_i_4_n_0 ),
        .O(D[2]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT4 #(
    .INIT(16'hF888)) 
    \Q[3]_i_3 
       (.I0(Immediate_Value[3]),
        .I1(Load_sele),
        .I2(Flags_OBUF),
        .I3(Q_reg_6),
        .O(\Q[3]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \Q[3]_i_4 
       (.I0(Load_sele),
        .I1(Q_reg_6),
        .O(\Q[3]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT3 #(
    .INIT(8'h01)) 
    \Q[3]_i_5 
       (.I0(\Q_reg[0] ),
        .I1(Q_reg_3),
        .I2(Q_reg_4),
        .O(Immediate_Value[3]));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT2 #(
    .INIT(4'h1)) 
    \Q[3]_i_6 
       (.I0(\Q_reg[0] ),
        .I1(Q_reg_4),
        .O(Load_sele));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT2 #(
    .INIT(4'h2)) 
    Q_i_1
       (.I0(Output_2_3bit_MUX[0]),
        .I1(Reset_IBUF),
        .O(Q_reg_0));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT2 #(
    .INIT(4'h2)) 
    Q_i_1__0
       (.I0(Output_2_3bit_MUX[1]),
        .I1(Reset_IBUF),
        .O(Q_reg_1));
  LUT2 #(
    .INIT(4'h2)) 
    Q_i_1__1
       (.I0(Output_2_3bit_MUX[2]),
        .I1(Reset_IBUF),
        .O(Q_i_1__1_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    Q_i_2
       (.I0(Q_i_3_n_0),
        .I1(Q_reg_7),
        .O(Output_2_3bit_MUX[0]));
  LUT2 #(
    .INIT(4'h8)) 
    Q_i_2__0
       (.I0(Q_i_3__0_n_0),
        .I1(Q_reg_8),
        .O(Output_2_3bit_MUX[1]));
  LUT2 #(
    .INIT(4'h8)) 
    Q_i_2__1
       (.I0(Q_i_3__1_n_0),
        .I1(Q_reg_9),
        .O(Output_2_3bit_MUX[2]));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT4 #(
    .INIT(16'hF888)) 
    Q_i_3
       (.I0(B[0]),
        .I1(Sel),
        .I2(HA0_S),
        .I3(En_0),
        .O(Q_i_3_n_0));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT4 #(
    .INIT(16'hF888)) 
    Q_i_3__0
       (.I0(B[0]),
        .I1(Sel),
        .I2(Q_reg_5),
        .I3(En_0),
        .O(Q_i_3__0_n_0));
  LUT4 #(
    .INIT(16'hF888)) 
    Q_i_3__1
       (.I0(B[2]),
        .I1(Sel),
        .I2(Output_3bit_Adder),
        .I3(En_0),
        .O(Q_i_3__1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    Q_i_5
       (.I0(\Q_reg[0] ),
        .I1(Q_reg_4),
        .I2(Q_reg_3),
        .O(B[0]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT3 #(
    .INIT(8'h82)) 
    Q_i_5__0
       (.I0(\Q_reg[0] ),
        .I1(Q_reg_4),
        .I2(Q_reg_3),
        .O(B[2]));
  FDRE #(
    .INIT(1'b0)) 
    Q_reg
       (.C(CLK),
        .CE(1'b1),
        .D(Q_i_1__1_n_0),
        .Q(\Q_reg[0] ),
        .R(1'b0));
endmodule

(* NotValidForBitStream *)
module Nano_Processor
   (Clk,
    Dis_LED,
    Dis_7Seg,
    Flags,
    AnodeSelector,
    Reset);
  input Clk;
  output [3:0]Dis_LED;
  output [6:0]Dis_7Seg;
  output [3:0]Flags;
  output [3:0]AnodeSelector;
  input Reset;

  wire \ADD_SUB_UNIT/C1 ;
  wire \ADD_SUB_UNIT/FA_2/HA0_S ;
  wire ADD_SUB_sele;
  wire [3:0]AnodeSelector;
  wire Clk;
  wire Clk_IBUF;
  wire Clk_IBUF_BUFG;
  wire [6:0]Dis_7Seg;
  wire [6:0]Dis_7Seg_OBUF;
  wire [3:0]Dis_LED;
  wire [3:0]Dis_LED_OBUF;
  wire [3:0]Flags;
  wire [3:0]Flags_OBUF;
  wire \MUX_2_way_3_bit/En ;
  wire \MUX_2_way_4_bit/En ;
  wire [7:1]\MUX_8_way_4_bit_1/decoder_out ;
  wire [2:1]\MUX_8_way_4_bit_2/decoder_out ;
  wire [2:0]Mem_Selector;
  wire [3:0]Output_2_4bit_MUX;
  wire [2:0]Output_8_4bit_MUX_1;
  wire [2:0]Output_8_4bit_MUX_2;
  wire [1:0]Output_Add_Sub;
  wire Program_Counter_n_10;
  wire Program_Counter_n_15;
  wire Program_Counter_n_16;
  wire Program_Counter_n_17;
  wire Program_Counter_n_18;
  wire Program_Counter_n_19;
  wire Program_Counter_n_20;
  wire Program_Counter_n_21;
  wire Program_Counter_n_22;
  wire Program_Counter_n_23;
  wire Reg_Bank_0_n_12;
  wire Reg_Bank_0_n_13;
  wire Reg_Bank_0_n_14;
  wire Reset;
  wire Reset_IBUF;
  wire Sel;
  wire [7:1]Select_Reg;
  wire Slow_Clk_0_n_0;

  OBUF \AnodeSelector_OBUF[0]_inst 
       (.I(1'b0),
        .O(AnodeSelector[0]));
  OBUF \AnodeSelector_OBUF[1]_inst 
       (.I(1'b1),
        .O(AnodeSelector[1]));
  OBUF \AnodeSelector_OBUF[2]_inst 
       (.I(1'b1),
        .O(AnodeSelector[2]));
  OBUF \AnodeSelector_OBUF[3]_inst 
       (.I(1'b1),
        .O(AnodeSelector[3]));
  BUFG Clk_IBUF_BUFG_inst
       (.I(Clk_IBUF),
        .O(Clk_IBUF_BUFG));
  IBUF Clk_IBUF_inst
       (.I(Clk),
        .O(Clk_IBUF));
  OBUF \Dis_7Seg_OBUF[0]_inst 
       (.I(Dis_7Seg_OBUF[0]),
        .O(Dis_7Seg[0]));
  OBUF \Dis_7Seg_OBUF[1]_inst 
       (.I(Dis_7Seg_OBUF[1]),
        .O(Dis_7Seg[1]));
  OBUF \Dis_7Seg_OBUF[2]_inst 
       (.I(Dis_7Seg_OBUF[2]),
        .O(Dis_7Seg[2]));
  OBUF \Dis_7Seg_OBUF[3]_inst 
       (.I(Dis_7Seg_OBUF[3]),
        .O(Dis_7Seg[3]));
  OBUF \Dis_7Seg_OBUF[4]_inst 
       (.I(Dis_7Seg_OBUF[4]),
        .O(Dis_7Seg[4]));
  OBUF \Dis_7Seg_OBUF[5]_inst 
       (.I(Dis_7Seg_OBUF[5]),
        .O(Dis_7Seg[5]));
  OBUF \Dis_7Seg_OBUF[6]_inst 
       (.I(Dis_7Seg_OBUF[6]),
        .O(Dis_7Seg[6]));
  OBUF \Dis_LED_OBUF[0]_inst 
       (.I(Dis_LED_OBUF[0]),
        .O(Dis_LED[0]));
  OBUF \Dis_LED_OBUF[1]_inst 
       (.I(Dis_LED_OBUF[1]),
        .O(Dis_LED[1]));
  OBUF \Dis_LED_OBUF[2]_inst 
       (.I(Dis_LED_OBUF[2]),
        .O(Dis_LED[2]));
  OBUF \Dis_LED_OBUF[3]_inst 
       (.I(Dis_LED_OBUF[3]),
        .O(Dis_LED[3]));
  OBUF \Flags_OBUF[0]_inst 
       (.I(Flags_OBUF[0]),
        .O(Flags[0]));
  OBUF \Flags_OBUF[1]_inst 
       (.I(Flags_OBUF[1]),
        .O(Flags[1]));
  OBUF \Flags_OBUF[2]_inst 
       (.I(Flags_OBUF[2]),
        .O(Flags[2]));
  OBUF \Flags_OBUF[3]_inst 
       (.I(Flags_OBUF[3]),
        .O(Flags[3]));
  PC Program_Counter
       (.ADD_SUB_sele(ADD_SUB_sele),
        .C1(\ADD_SUB_UNIT/C1 ),
        .CLK(Slow_Clk_0_n_0),
        .D({Output_2_4bit_MUX[3],Output_2_4bit_MUX[1:0]}),
        .En(\MUX_2_way_4_bit/En ),
        .En_0(\MUX_2_way_3_bit/En ),
        .Flags_OBUF(Flags_OBUF[3]),
        .HA0_S(\ADD_SUB_UNIT/FA_2/HA0_S ),
        .Mem_Selector(Mem_Selector),
        .Output_8_4bit_MUX_1({Output_8_4bit_MUX_1[2],Output_8_4bit_MUX_1[0]}),
        .Output_8_4bit_MUX_2({Output_8_4bit_MUX_2[2],Output_8_4bit_MUX_2[0]}),
        .Output_Add_Sub(Output_Add_Sub),
        .Q_reg(Program_Counter_n_10),
        .\Q_reg[0] (Program_Counter_n_16),
        .\Q_reg[0]_0 (Program_Counter_n_20),
        .\Q_reg[1] (Program_Counter_n_17),
        .\Q_reg[1]_0 (Program_Counter_n_21),
        .\Q_reg[2] (Program_Counter_n_15),
        .\Q_reg[3] (\MUX_8_way_4_bit_2/decoder_out ),
        .\Q_reg[3]_0 ({\MUX_8_way_4_bit_1/decoder_out [7],\MUX_8_way_4_bit_1/decoder_out [1]}),
        .\Q_reg[3]_1 (Program_Counter_n_19),
        .\Q_reg[3]_2 (Program_Counter_n_22),
        .\Q_reg[3]_3 (Program_Counter_n_23),
        .Q_reg_0(Program_Counter_n_18),
        .Q_reg_1(Reg_Bank_0_n_12),
        .Q_reg_2(Reg_Bank_0_n_13),
        .Q_reg_3(Reg_Bank_0_n_14),
        .Reset_IBUF(Reset_IBUF),
        .Sel(Sel),
        .Select_Reg({Select_Reg[7],Select_Reg[2:1]}));
  Reg_bank Reg_Bank_0
       (.ADD_SUB_sele(ADD_SUB_sele),
        .C1(\ADD_SUB_UNIT/C1 ),
        .CLK(Slow_Clk_0_n_0),
        .D({Output_2_4bit_MUX[3],Output_2_4bit_MUX[1:0]}),
        .Dis_7Seg_OBUF(Dis_7Seg_OBUF),
        .En(\MUX_2_way_3_bit/En ),
        .En_0(\MUX_2_way_4_bit/En ),
        .Flags_OBUF(Flags_OBUF),
        .HA0_S(\ADD_SUB_UNIT/FA_2/HA0_S ),
        .Mem_Selector(Mem_Selector),
        .Q(Dis_LED_OBUF),
        .Q_reg({Output_8_4bit_MUX_1[2],Output_8_4bit_MUX_1[0]}),
        .\Q_reg[1] (Output_Add_Sub),
        .\Q_reg[3] ({Output_8_4bit_MUX_2[2],Output_8_4bit_MUX_2[0]}),
        .Q_reg_0(Reg_Bank_0_n_12),
        .Q_reg_1(Reg_Bank_0_n_13),
        .Q_reg_10(Program_Counter_n_19),
        .Q_reg_11(Program_Counter_n_20),
        .Q_reg_12(Program_Counter_n_21),
        .Q_reg_13(Program_Counter_n_22),
        .Q_reg_14(Program_Counter_n_23),
        .Q_reg_2(Reg_Bank_0_n_14),
        .Q_reg_3(Program_Counter_n_10),
        .Q_reg_4({\MUX_8_way_4_bit_1/decoder_out [7],\MUX_8_way_4_bit_1/decoder_out [1]}),
        .Q_reg_5(\MUX_8_way_4_bit_2/decoder_out ),
        .Q_reg_6(Program_Counter_n_15),
        .Q_reg_7(Program_Counter_n_16),
        .Q_reg_8(Program_Counter_n_17),
        .Q_reg_9(Program_Counter_n_18),
        .Reset_IBUF(Reset_IBUF),
        .Sel(Sel),
        .Select_Reg({Select_Reg[7],Select_Reg[2:1]}));
  IBUF Reset_IBUF_inst
       (.I(Reset),
        .O(Reset_IBUF));
  Slow_Clk Slow_Clk_0
       (.CLK(Slow_Clk_0_n_0),
        .Clk_IBUF_BUFG(Clk_IBUF_BUFG));
endmodule

module PC
   (Mem_Selector,
    \Q_reg[3] ,
    Select_Reg,
    \Q_reg[3]_0 ,
    Q_reg,
    C1,
    HA0_S,
    ADD_SUB_sele,
    En,
    \Q_reg[2] ,
    \Q_reg[0] ,
    \Q_reg[1] ,
    Q_reg_0,
    \Q_reg[3]_1 ,
    \Q_reg[0]_0 ,
    \Q_reg[1]_0 ,
    \Q_reg[3]_2 ,
    \Q_reg[3]_3 ,
    D,
    CLK,
    Output_8_4bit_MUX_2,
    Output_8_4bit_MUX_1,
    Reset_IBUF,
    Sel,
    En_0,
    Output_Add_Sub,
    Flags_OBUF,
    Q_reg_1,
    Q_reg_2,
    Q_reg_3);
  output [2:0]Mem_Selector;
  output [1:0]\Q_reg[3] ;
  output [2:0]Select_Reg;
  output [1:0]\Q_reg[3]_0 ;
  output Q_reg;
  output C1;
  output HA0_S;
  output ADD_SUB_sele;
  output En;
  output \Q_reg[2] ;
  output \Q_reg[0] ;
  output \Q_reg[1] ;
  output Q_reg_0;
  output \Q_reg[3]_1 ;
  output \Q_reg[0]_0 ;
  output \Q_reg[1]_0 ;
  output \Q_reg[3]_2 ;
  output \Q_reg[3]_3 ;
  output [2:0]D;
  input CLK;
  input [1:0]Output_8_4bit_MUX_2;
  input [1:0]Output_8_4bit_MUX_1;
  input Reset_IBUF;
  input Sel;
  input En_0;
  input [1:0]Output_Add_Sub;
  input [0:0]Flags_OBUF;
  input Q_reg_1;
  input Q_reg_2;
  input Q_reg_3;

  wire ADD_SUB_sele;
  wire \Adder_3_bit_0/FA_0/HA0_S ;
  wire C1;
  wire CLK;
  wire [2:0]D;
  wire D_FF_0_n_5;
  wire D_FF_2_n_6;
  wire D_FF_2_n_7;
  wire En;
  wire En_0;
  wire [0:0]Flags_OBUF;
  wire HA0_S;
  wire [2:0]Mem_Selector;
  wire [2:2]Output_3bit_Adder;
  wire [1:0]Output_8_4bit_MUX_1;
  wire [1:0]Output_8_4bit_MUX_2;
  wire [1:0]Output_Add_Sub;
  wire Q_reg;
  wire \Q_reg[0] ;
  wire \Q_reg[0]_0 ;
  wire \Q_reg[1] ;
  wire \Q_reg[1]_0 ;
  wire \Q_reg[2] ;
  wire [1:0]\Q_reg[3] ;
  wire [1:0]\Q_reg[3]_0 ;
  wire \Q_reg[3]_1 ;
  wire \Q_reg[3]_2 ;
  wire \Q_reg[3]_3 ;
  wire Q_reg_0;
  wire Q_reg_1;
  wire Q_reg_2;
  wire Q_reg_3;
  wire Reset_IBUF;
  wire Sel;
  wire [2:0]Select_Reg;

  D_FF D_FF_0
       (.CLK(CLK),
        .HA0_S(\Adder_3_bit_0/FA_0/HA0_S ),
        .Output_3bit_Adder(Output_3bit_Adder),
        .\Q_reg[0] (Mem_Selector[0]),
        .Q_reg_0(Q_reg),
        .Q_reg_1(D_FF_0_n_5),
        .Q_reg_2(D_FF_2_n_6),
        .Q_reg_3(Mem_Selector[1]),
        .Q_reg_4(Mem_Selector[2]),
        .Select_Reg(Select_Reg));
  D_FF_2 D_FF_1
       (.ADD_SUB_sele(ADD_SUB_sele),
        .CLK(CLK),
        .HA0_S(HA0_S),
        .Output_8_4bit_MUX_1(Output_8_4bit_MUX_1[1]),
        .Output_8_4bit_MUX_2(Output_8_4bit_MUX_2[1]),
        .\Q_reg[0] (Mem_Selector[1]),
        .\Q_reg[3] (En),
        .Q_reg_0(D_FF_2_n_7),
        .Q_reg_1(Mem_Selector[0]),
        .Q_reg_2(Mem_Selector[2]));
  D_FF_3 D_FF_2
       (.C1(C1),
        .CLK(CLK),
        .D(D),
        .En_0(En_0),
        .Flags_OBUF(Flags_OBUF),
        .HA0_S(\Adder_3_bit_0/FA_0/HA0_S ),
        .Output_3bit_Adder(Output_3bit_Adder),
        .Output_8_4bit_MUX_1(Output_8_4bit_MUX_1[0]),
        .Output_8_4bit_MUX_2(Output_8_4bit_MUX_2[0]),
        .Output_Add_Sub(Output_Add_Sub),
        .\Q_reg[0] (Mem_Selector[2]),
        .\Q_reg[0]_0 (\Q_reg[0] ),
        .\Q_reg[0]_1 (\Q_reg[0]_0 ),
        .\Q_reg[1] (\Q_reg[1] ),
        .\Q_reg[1]_0 (\Q_reg[1]_0 ),
        .\Q_reg[2] (\Q_reg[2] ),
        .\Q_reg[3] (\Q_reg[3] [0]),
        .\Q_reg[3]_0 (\Q_reg[3]_0 [0]),
        .\Q_reg[3]_1 (\Q_reg[3]_0 [1]),
        .\Q_reg[3]_2 (\Q_reg[3] [1]),
        .\Q_reg[3]_3 (\Q_reg[3]_1 ),
        .\Q_reg[3]_4 (\Q_reg[3]_2 ),
        .\Q_reg[3]_5 (\Q_reg[3]_3 ),
        .Q_reg_0(D_FF_2_n_6),
        .Q_reg_1(D_FF_2_n_7),
        .Q_reg_2(Q_reg_0),
        .Q_reg_3(Mem_Selector[0]),
        .Q_reg_4(Mem_Selector[1]),
        .Q_reg_5(D_FF_0_n_5),
        .Q_reg_6(En),
        .Q_reg_7(Q_reg_1),
        .Q_reg_8(Q_reg_2),
        .Q_reg_9(Q_reg_3),
        .Reset_IBUF(Reset_IBUF),
        .Sel(Sel));
endmodule

module Reg_4_bit
   (Q,
    Select_Reg,
    D,
    CLK,
    Reset_IBUF);
  output [3:0]Q;
  input [0:0]Select_Reg;
  input [3:0]D;
  input CLK;
  input Reset_IBUF;

  wire CLK;
  wire [3:0]D;
  wire [3:0]Q;
  wire Reset_IBUF;
  wire [0:0]Select_Reg;

  FDCE #(
    .INIT(1'b0)) 
    \Q_reg[0] 
       (.C(CLK),
        .CE(Select_Reg),
        .CLR(Reset_IBUF),
        .D(D[0]),
        .Q(Q[0]));
  FDCE #(
    .INIT(1'b0)) 
    \Q_reg[1] 
       (.C(CLK),
        .CE(Select_Reg),
        .CLR(Reset_IBUF),
        .D(D[1]),
        .Q(Q[1]));
  FDCE #(
    .INIT(1'b0)) 
    \Q_reg[2] 
       (.C(CLK),
        .CE(Select_Reg),
        .CLR(Reset_IBUF),
        .D(D[2]),
        .Q(Q[2]));
  FDCE #(
    .INIT(1'b0)) 
    \Q_reg[3] 
       (.C(CLK),
        .CE(Select_Reg),
        .CLR(Reset_IBUF),
        .D(D[3]),
        .Q(Q[3]));
endmodule

(* ORIG_REF_NAME = "Reg_4_bit" *) 
module Reg_4_bit_0
   (Flags_OBUF,
    \Q_reg[1]_0 ,
    \Q_reg[0]_0 ,
    \Q_reg[3]_0 ,
    ADD_SUB_sele,
    Output_8_4bit_MUX_1,
    HA0_S,
    \Q_reg[0]_1 ,
    Mem_Selector,
    C1,
    \Q_reg[2]_0 ,
    Q_reg,
    Q,
    Q_reg_0,
    Q_reg_1,
    Q_reg_2,
    Q_reg_3,
    Select_Reg,
    D,
    CLK,
    Reset_IBUF);
  output [3:0]Flags_OBUF;
  output [0:0]\Q_reg[1]_0 ;
  output \Q_reg[0]_0 ;
  output [0:0]\Q_reg[3]_0 ;
  input ADD_SUB_sele;
  input [1:0]Output_8_4bit_MUX_1;
  input HA0_S;
  input \Q_reg[0]_1 ;
  input [2:0]Mem_Selector;
  input C1;
  input \Q_reg[2]_0 ;
  input [1:0]Q_reg;
  input [3:0]Q;
  input Q_reg_0;
  input Q_reg_1;
  input Q_reg_2;
  input Q_reg_3;
  input [0:0]Select_Reg;
  input [3:0]D;
  input CLK;
  input Reset_IBUF;

  wire \ADD_SUB_UNIT/C3 ;
  wire ADD_SUB_sele;
  wire C1;
  wire CLK;
  wire [3:0]D;
  wire [3:0]Flags_OBUF;
  wire \Flags_OBUF[2]_inst_i_2_n_0 ;
  wire \Flags_OBUF[2]_inst_i_7_n_0 ;
  wire \Flags_OBUF[3]_inst_i_12_n_0 ;
  wire \Flags_OBUF[3]_inst_i_14_n_0 ;
  wire \Flags_OBUF[3]_inst_i_18_n_0 ;
  wire HA0_S;
  wire [2:0]Mem_Selector;
  wire [1:0]Output_8_4bit_MUX_1;
  wire [3:3]Output_8_4bit_MUX_2;
  wire [3:0]Q;
  wire [1:0]Q_reg;
  wire \Q_reg[0]_0 ;
  wire \Q_reg[0]_1 ;
  wire [0:0]\Q_reg[1]_0 ;
  wire \Q_reg[2]_0 ;
  wire [0:0]\Q_reg[3]_0 ;
  wire Q_reg_0;
  wire Q_reg_1;
  wire Q_reg_2;
  wire Q_reg_3;
  wire [3:0]R2_Out;
  wire Reset_IBUF;
  wire [0:0]Select_Reg;

  LUT6 #(
    .INIT(64'hFEFFABAAA8AA0200)) 
    \Flags_OBUF[0]_inst_i_1 
       (.I0(\ADD_SUB_UNIT/C3 ),
        .I1(Mem_Selector[2]),
        .I2(Mem_Selector[0]),
        .I3(Mem_Selector[1]),
        .I4(Output_8_4bit_MUX_2),
        .I5(Output_8_4bit_MUX_1[1]),
        .O(Flags_OBUF[0]));
  LUT6 #(
    .INIT(64'h1111114188888828)) 
    \Flags_OBUF[1]_inst_i_1 
       (.I0(Output_8_4bit_MUX_1[1]),
        .I1(Output_8_4bit_MUX_2),
        .I2(Mem_Selector[1]),
        .I3(Mem_Selector[0]),
        .I4(Mem_Selector[2]),
        .I5(\ADD_SUB_UNIT/C3 ),
        .O(Flags_OBUF[1]));
  LUT5 #(
    .INIT(32'h82282882)) 
    \Flags_OBUF[2]_inst_i_1 
       (.I0(\Flags_OBUF[2]_inst_i_2_n_0 ),
        .I1(Output_8_4bit_MUX_2),
        .I2(ADD_SUB_sele),
        .I3(Output_8_4bit_MUX_1[1]),
        .I4(\ADD_SUB_UNIT/C3 ),
        .O(Flags_OBUF[2]));
  LUT6 #(
    .INIT(64'h8202008000808201)) 
    \Flags_OBUF[2]_inst_i_2 
       (.I0(HA0_S),
        .I1(\Q_reg[0]_0 ),
        .I2(\Q_reg[0]_1 ),
        .I3(ADD_SUB_sele),
        .I4(\Q_reg[1]_0 ),
        .I5(Output_8_4bit_MUX_1[0]),
        .O(\Flags_OBUF[2]_inst_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \Flags_OBUF[2]_inst_i_5 
       (.I0(\Flags_OBUF[2]_inst_i_7_n_0 ),
        .I1(Q_reg_0),
        .O(\Q_reg[0]_0 ));
  LUT4 #(
    .INIT(16'hF888)) 
    \Flags_OBUF[2]_inst_i_7 
       (.I0(R2_Out[0]),
        .I1(Q_reg[1]),
        .I2(Q[0]),
        .I3(Q_reg[0]),
        .O(\Flags_OBUF[2]_inst_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h9996999966696666)) 
    \Flags_OBUF[3]_inst_i_1 
       (.I0(\ADD_SUB_UNIT/C3 ),
        .I1(Output_8_4bit_MUX_1[1]),
        .I2(Mem_Selector[2]),
        .I3(Mem_Selector[0]),
        .I4(Mem_Selector[1]),
        .I5(Output_8_4bit_MUX_2),
        .O(Flags_OBUF[3]));
  LUT4 #(
    .INIT(16'hF888)) 
    \Flags_OBUF[3]_inst_i_12 
       (.I0(R2_Out[3]),
        .I1(Q_reg[1]),
        .I2(Q[3]),
        .I3(Q_reg[0]),
        .O(\Flags_OBUF[3]_inst_i_12_n_0 ));
  LUT4 #(
    .INIT(16'hF888)) 
    \Flags_OBUF[3]_inst_i_14 
       (.I0(R2_Out[1]),
        .I1(Q_reg[1]),
        .I2(Q[1]),
        .I3(Q_reg[0]),
        .O(\Flags_OBUF[3]_inst_i_14_n_0 ));
  LUT4 #(
    .INIT(16'hF888)) 
    \Flags_OBUF[3]_inst_i_18 
       (.I0(R2_Out[2]),
        .I1(Q_reg[1]),
        .I2(Q[2]),
        .I3(Q_reg[0]),
        .O(\Flags_OBUF[3]_inst_i_18_n_0 ));
  LUT6 #(
    .INIT(64'hB2FFFFE800E8B200)) 
    \Flags_OBUF[3]_inst_i_2 
       (.I0(C1),
        .I1(\Q_reg[1]_0 ),
        .I2(Output_8_4bit_MUX_1[0]),
        .I3(ADD_SUB_sele),
        .I4(\Q_reg[3]_0 ),
        .I5(\Q_reg[2]_0 ),
        .O(\ADD_SUB_UNIT/C3 ));
  LUT2 #(
    .INIT(4'h8)) 
    \Flags_OBUF[3]_inst_i_4 
       (.I0(\Flags_OBUF[3]_inst_i_12_n_0 ),
        .I1(Q_reg_3),
        .O(Output_8_4bit_MUX_2));
  LUT2 #(
    .INIT(4'h8)) 
    \Flags_OBUF[3]_inst_i_6 
       (.I0(\Flags_OBUF[3]_inst_i_14_n_0 ),
        .I1(Q_reg_1),
        .O(\Q_reg[1]_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \Flags_OBUF[3]_inst_i_8 
       (.I0(\Flags_OBUF[3]_inst_i_18_n_0 ),
        .I1(Q_reg_2),
        .O(\Q_reg[3]_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \Q_reg[0] 
       (.C(CLK),
        .CE(Select_Reg),
        .CLR(Reset_IBUF),
        .D(D[0]),
        .Q(R2_Out[0]));
  FDCE #(
    .INIT(1'b0)) 
    \Q_reg[1] 
       (.C(CLK),
        .CE(Select_Reg),
        .CLR(Reset_IBUF),
        .D(D[1]),
        .Q(R2_Out[1]));
  FDCE #(
    .INIT(1'b0)) 
    \Q_reg[2] 
       (.C(CLK),
        .CE(Select_Reg),
        .CLR(Reset_IBUF),
        .D(D[2]),
        .Q(R2_Out[2]));
  FDCE #(
    .INIT(1'b0)) 
    \Q_reg[3] 
       (.C(CLK),
        .CE(Select_Reg),
        .CLR(Reset_IBUF),
        .D(D[3]),
        .Q(R2_Out[3]));
endmodule

(* ORIG_REF_NAME = "Reg_4_bit" *) 
module Reg_4_bit_1
   (Q_reg,
    Output_8_4bit_MUX_1,
    \Q_reg[0]_0 ,
    Q_reg_0,
    Q_reg_1,
    \Q_reg[1]_0 ,
    Q_reg_2,
    Q_reg_3,
    Q_reg_4,
    Q,
    D,
    Dis_7Seg_OBUF,
    Q_reg_5,
    \Q_reg[0]_1 ,
    ADD_SUB_sele,
    \Q_reg[1]_1 ,
    HA0_S,
    En_0,
    Q_reg_6,
    \Q_reg[3]_0 ,
    Q_reg_7,
    Q_reg_8,
    Q_reg_9,
    Q_reg_10,
    Q_reg_11,
    Select_Reg,
    Q_reg_12,
    CLK,
    Reset_IBUF);
  output Q_reg;
  output [1:0]Output_8_4bit_MUX_1;
  output \Q_reg[0]_0 ;
  output Q_reg_0;
  output Q_reg_1;
  output [1:0]\Q_reg[1]_0 ;
  output Q_reg_2;
  output Q_reg_3;
  output Q_reg_4;
  output [3:0]Q;
  output [0:0]D;
  output [6:0]Dis_7Seg_OBUF;
  input Q_reg_5;
  input \Q_reg[0]_1 ;
  input ADD_SUB_sele;
  input [0:0]\Q_reg[1]_1 ;
  input HA0_S;
  input En_0;
  input [1:0]Q_reg_6;
  input [3:0]\Q_reg[3]_0 ;
  input Q_reg_7;
  input Q_reg_8;
  input Q_reg_9;
  input Q_reg_10;
  input Q_reg_11;
  input [0:0]Select_Reg;
  input [2:0]Q_reg_12;
  input CLK;
  input Reset_IBUF;

  wire ADD_SUB_sele;
  wire CLK;
  wire [0:0]D;
  wire [6:0]Dis_7Seg_OBUF;
  wire En_0;
  wire \Flags_OBUF[2]_inst_i_9_n_0 ;
  wire \Flags_OBUF[3]_inst_i_10_n_0 ;
  wire \Flags_OBUF[3]_inst_i_16_n_0 ;
  wire \Flags_OBUF[3]_inst_i_20_n_0 ;
  wire HA0_S;
  wire [1:0]Output_8_4bit_MUX_1;
  wire [2:2]Output_Add_Sub;
  wire [3:0]Q;
  wire \Q[2]_i_2_n_0 ;
  wire Q_reg;
  wire \Q_reg[0]_0 ;
  wire \Q_reg[0]_1 ;
  wire [1:0]\Q_reg[1]_0 ;
  wire [0:0]\Q_reg[1]_1 ;
  wire [3:0]\Q_reg[3]_0 ;
  wire Q_reg_0;
  wire Q_reg_1;
  wire Q_reg_10;
  wire Q_reg_11;
  wire [2:0]Q_reg_12;
  wire Q_reg_2;
  wire Q_reg_3;
  wire Q_reg_4;
  wire Q_reg_5;
  wire [1:0]Q_reg_6;
  wire Q_reg_7;
  wire Q_reg_8;
  wire Q_reg_9;
  wire Reset_IBUF;
  wire [0:0]Select_Reg;

  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT4 #(
    .INIT(16'h2094)) 
    \Dis_7Seg_OBUF[0]_inst_i_1 
       (.I0(Q[3]),
        .I1(Q[2]),
        .I2(Q[0]),
        .I3(Q[1]),
        .O(Dis_7Seg_OBUF[0]));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT4 #(
    .INIT(16'hA4C8)) 
    \Dis_7Seg_OBUF[1]_inst_i_1 
       (.I0(Q[3]),
        .I1(Q[2]),
        .I2(Q[1]),
        .I3(Q[0]),
        .O(Dis_7Seg_OBUF[1]));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT4 #(
    .INIT(16'hA210)) 
    \Dis_7Seg_OBUF[2]_inst_i_1 
       (.I0(Q[3]),
        .I1(Q[0]),
        .I2(Q[1]),
        .I3(Q[2]),
        .O(Dis_7Seg_OBUF[2]));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT4 #(
    .INIT(16'hC214)) 
    \Dis_7Seg_OBUF[3]_inst_i_1 
       (.I0(Q[3]),
        .I1(Q[2]),
        .I2(Q[0]),
        .I3(Q[1]),
        .O(Dis_7Seg_OBUF[3]));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT4 #(
    .INIT(16'h5710)) 
    \Dis_7Seg_OBUF[4]_inst_i_1 
       (.I0(Q[3]),
        .I1(Q[1]),
        .I2(Q[2]),
        .I3(Q[0]),
        .O(Dis_7Seg_OBUF[4]));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT4 #(
    .INIT(16'h5190)) 
    \Dis_7Seg_OBUF[5]_inst_i_1 
       (.I0(Q[3]),
        .I1(Q[2]),
        .I2(Q[0]),
        .I3(Q[1]),
        .O(Dis_7Seg_OBUF[5]));
  LUT4 #(
    .INIT(16'h4025)) 
    \Dis_7Seg_OBUF[6]_inst_i_1 
       (.I0(Q[3]),
        .I1(Q[0]),
        .I2(Q[2]),
        .I3(Q[1]),
        .O(Dis_7Seg_OBUF[6]));
  LUT2 #(
    .INIT(4'h8)) 
    \Flags_OBUF[2]_inst_i_6 
       (.I0(\Flags_OBUF[2]_inst_i_9_n_0 ),
        .I1(Q_reg_8),
        .O(\Q_reg[0]_0 ));
  LUT4 #(
    .INIT(16'hF888)) 
    \Flags_OBUF[2]_inst_i_9 
       (.I0(Q[0]),
        .I1(Q_reg_6[1]),
        .I2(\Q_reg[3]_0 [0]),
        .I3(Q_reg_6[0]),
        .O(\Flags_OBUF[2]_inst_i_9_n_0 ));
  LUT4 #(
    .INIT(16'hF888)) 
    \Flags_OBUF[3]_inst_i_10 
       (.I0(Q[3]),
        .I1(Q_reg_6[1]),
        .I2(\Q_reg[3]_0 [3]),
        .I3(Q_reg_6[0]),
        .O(\Flags_OBUF[3]_inst_i_10_n_0 ));
  LUT4 #(
    .INIT(16'hF888)) 
    \Flags_OBUF[3]_inst_i_16 
       (.I0(Q[1]),
        .I1(Q_reg_6[1]),
        .I2(\Q_reg[3]_0 [1]),
        .I3(Q_reg_6[0]),
        .O(\Flags_OBUF[3]_inst_i_16_n_0 ));
  LUT4 #(
    .INIT(16'hF888)) 
    \Flags_OBUF[3]_inst_i_20 
       (.I0(Q[2]),
        .I1(Q_reg_6[1]),
        .I2(\Q_reg[3]_0 [2]),
        .I3(Q_reg_6[0]),
        .O(\Flags_OBUF[3]_inst_i_20_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \Flags_OBUF[3]_inst_i_3 
       (.I0(\Flags_OBUF[3]_inst_i_10_n_0 ),
        .I1(Q_reg_11),
        .O(Output_8_4bit_MUX_1[1]));
  LUT2 #(
    .INIT(4'h8)) 
    \Flags_OBUF[3]_inst_i_7 
       (.I0(\Flags_OBUF[3]_inst_i_16_n_0 ),
        .I1(Q_reg_9),
        .O(Output_8_4bit_MUX_1[0]));
  LUT2 #(
    .INIT(4'h8)) 
    \Flags_OBUF[3]_inst_i_9 
       (.I0(\Flags_OBUF[3]_inst_i_20_n_0 ),
        .I1(Q_reg_10),
        .O(Q_reg_0));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \Q[0]_i_5 
       (.I0(\Q_reg[0]_0 ),
        .I1(\Q_reg[0]_1 ),
        .O(\Q_reg[1]_0 [0]));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT5 #(
    .INIT(32'h4B87B478)) 
    \Q[1]_i_4 
       (.I0(\Q_reg[0]_0 ),
        .I1(\Q_reg[0]_1 ),
        .I2(Output_8_4bit_MUX_1[0]),
        .I3(ADD_SUB_sele),
        .I4(\Q_reg[1]_1 ),
        .O(\Q_reg[1]_0 [1]));
  LUT2 #(
    .INIT(4'h8)) 
    \Q[2]_i_1 
       (.I0(\Q[2]_i_2_n_0 ),
        .I1(Q_reg_7),
        .O(D));
  LUT2 #(
    .INIT(4'h8)) 
    \Q[2]_i_2 
       (.I0(Output_Add_Sub),
        .I1(En_0),
        .O(\Q[2]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h41D74747BE28B8B8)) 
    \Q[2]_i_4 
       (.I0(Output_8_4bit_MUX_1[0]),
        .I1(\Q_reg[1]_1 ),
        .I2(ADD_SUB_sele),
        .I3(\Q_reg[0]_0 ),
        .I4(\Q_reg[0]_1 ),
        .I5(HA0_S),
        .O(Output_Add_Sub));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT2 #(
    .INIT(4'hE)) 
    Q_i_4
       (.I0(Q_reg_1),
        .I1(Q_reg),
        .O(Q_reg_2));
  LUT2 #(
    .INIT(4'hE)) 
    Q_i_4__0
       (.I0(Q_reg_1),
        .I1(Q_reg),
        .O(Q_reg_3));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT2 #(
    .INIT(4'hE)) 
    Q_i_4__1
       (.I0(Q_reg_1),
        .I1(Q_reg),
        .O(Q_reg_4));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT5 #(
    .INIT(32'h00000001)) 
    Q_i_6
       (.I0(Q_reg_0),
        .I1(Output_8_4bit_MUX_1[1]),
        .I2(\Q_reg[0]_0 ),
        .I3(Output_8_4bit_MUX_1[0]),
        .I4(Q_reg_5),
        .O(Q_reg_1));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    Q_i_8
       (.I0(Q_reg_5),
        .I1(Output_8_4bit_MUX_1[0]),
        .I2(\Q_reg[0]_0 ),
        .I3(Output_8_4bit_MUX_1[1]),
        .I4(Q_reg_0),
        .O(Q_reg));
  FDCE #(
    .INIT(1'b0)) 
    \Q_reg[0] 
       (.C(CLK),
        .CE(Select_Reg),
        .CLR(Reset_IBUF),
        .D(Q_reg_12[0]),
        .Q(Q[0]));
  FDCE #(
    .INIT(1'b0)) 
    \Q_reg[1] 
       (.C(CLK),
        .CE(Select_Reg),
        .CLR(Reset_IBUF),
        .D(Q_reg_12[1]),
        .Q(Q[1]));
  FDCE #(
    .INIT(1'b0)) 
    \Q_reg[2] 
       (.C(CLK),
        .CE(Select_Reg),
        .CLR(Reset_IBUF),
        .D(D),
        .Q(Q[2]));
  FDCE #(
    .INIT(1'b0)) 
    \Q_reg[3] 
       (.C(CLK),
        .CE(Select_Reg),
        .CLR(Reset_IBUF),
        .D(Q_reg_12[2]),
        .Q(Q[3]));
endmodule

module Reg_bank
   (En,
    Q_reg,
    Sel,
    Flags_OBUF,
    \Q_reg[3] ,
    \Q_reg[1] ,
    Q_reg_0,
    Q_reg_1,
    Q_reg_2,
    Q,
    Dis_7Seg_OBUF,
    Q_reg_3,
    ADD_SUB_sele,
    HA0_S,
    Mem_Selector,
    C1,
    En_0,
    Q_reg_4,
    Q_reg_5,
    D,
    Q_reg_6,
    Q_reg_7,
    Q_reg_8,
    Q_reg_9,
    Q_reg_10,
    Q_reg_11,
    Q_reg_12,
    Q_reg_13,
    Q_reg_14,
    Select_Reg,
    CLK,
    Reset_IBUF);
  output En;
  output [1:0]Q_reg;
  output Sel;
  output [3:0]Flags_OBUF;
  output [1:0]\Q_reg[3] ;
  output [1:0]\Q_reg[1] ;
  output Q_reg_0;
  output Q_reg_1;
  output Q_reg_2;
  output [3:0]Q;
  output [6:0]Dis_7Seg_OBUF;
  input Q_reg_3;
  input ADD_SUB_sele;
  input HA0_S;
  input [2:0]Mem_Selector;
  input C1;
  input En_0;
  input [1:0]Q_reg_4;
  input [1:0]Q_reg_5;
  input [2:0]D;
  input Q_reg_6;
  input Q_reg_7;
  input Q_reg_8;
  input Q_reg_9;
  input Q_reg_10;
  input Q_reg_11;
  input Q_reg_12;
  input Q_reg_13;
  input Q_reg_14;
  input [2:0]Select_Reg;
  input CLK;
  input Reset_IBUF;

  wire ADD_SUB_sele;
  wire C1;
  wire CLK;
  wire [2:0]D;
  wire [6:0]Dis_7Seg_OBUF;
  wire En;
  wire En_0;
  wire [3:0]Flags_OBUF;
  wire HA0_S;
  wire [2:0]Mem_Selector;
  wire [2:2]Output_2_4bit_MUX;
  wire [3:1]Output_8_4bit_MUX_1;
  wire [1:1]Output_8_4bit_MUX_2;
  wire [3:0]Q;
  wire [1:0]Q_reg;
  wire [1:0]\Q_reg[1] ;
  wire [1:0]\Q_reg[3] ;
  wire Q_reg_0;
  wire Q_reg_1;
  wire Q_reg_10;
  wire Q_reg_11;
  wire Q_reg_12;
  wire Q_reg_13;
  wire Q_reg_14;
  wire Q_reg_2;
  wire Q_reg_3;
  wire [1:0]Q_reg_4;
  wire [1:0]Q_reg_5;
  wire Q_reg_6;
  wire Q_reg_7;
  wire Q_reg_8;
  wire Q_reg_9;
  wire [3:0]R1_Out;
  wire Reset_IBUF;
  wire Sel;
  wire [2:0]Select_Reg;

  Reg_4_bit R1
       (.CLK(CLK),
        .D({D[2],Output_2_4bit_MUX,D[1:0]}),
        .Q(R1_Out),
        .Reset_IBUF(Reset_IBUF),
        .Select_Reg(Select_Reg[0]));
  Reg_4_bit_0 R2
       (.ADD_SUB_sele(ADD_SUB_sele),
        .C1(C1),
        .CLK(CLK),
        .D({D[2],Output_2_4bit_MUX,D[1:0]}),
        .Flags_OBUF(Flags_OBUF),
        .HA0_S(HA0_S),
        .Mem_Selector(Mem_Selector),
        .Output_8_4bit_MUX_1({Output_8_4bit_MUX_1[3],Output_8_4bit_MUX_1[1]}),
        .Q(R1_Out),
        .Q_reg(Q_reg_5),
        .\Q_reg[0]_0 (\Q_reg[3] [0]),
        .\Q_reg[0]_1 (Q_reg[0]),
        .\Q_reg[1]_0 (Output_8_4bit_MUX_2),
        .\Q_reg[2]_0 (Q_reg[1]),
        .\Q_reg[3]_0 (\Q_reg[3] [1]),
        .Q_reg_0(Q_reg_11),
        .Q_reg_1(Q_reg_12),
        .Q_reg_2(Q_reg_13),
        .Q_reg_3(Q_reg_14),
        .Reset_IBUF(Reset_IBUF),
        .Select_Reg(Select_Reg[1]));
  Reg_4_bit_1 R7
       (.ADD_SUB_sele(ADD_SUB_sele),
        .CLK(CLK),
        .D(Output_2_4bit_MUX),
        .Dis_7Seg_OBUF(Dis_7Seg_OBUF),
        .En_0(En_0),
        .HA0_S(HA0_S),
        .Output_8_4bit_MUX_1({Output_8_4bit_MUX_1[3],Output_8_4bit_MUX_1[1]}),
        .Q(Q),
        .Q_reg(En),
        .\Q_reg[0]_0 (Q_reg[0]),
        .\Q_reg[0]_1 (\Q_reg[3] [0]),
        .\Q_reg[1]_0 (\Q_reg[1] ),
        .\Q_reg[1]_1 (Output_8_4bit_MUX_2),
        .\Q_reg[3]_0 (R1_Out),
        .Q_reg_0(Q_reg[1]),
        .Q_reg_1(Sel),
        .Q_reg_10(Q_reg_9),
        .Q_reg_11(Q_reg_10),
        .Q_reg_12(D),
        .Q_reg_2(Q_reg_0),
        .Q_reg_3(Q_reg_1),
        .Q_reg_4(Q_reg_2),
        .Q_reg_5(Q_reg_3),
        .Q_reg_6(Q_reg_4),
        .Q_reg_7(Q_reg_6),
        .Q_reg_8(Q_reg_7),
        .Q_reg_9(Q_reg_8),
        .Reset_IBUF(Reset_IBUF),
        .Select_Reg(Select_Reg[2]));
endmodule

module Slow_Clk
   (CLK,
    Clk_IBUF_BUFG);
  output CLK;
  input Clk_IBUF_BUFG;

  wire CLK;
  wire Clk_IBUF_BUFG;
  wire Clk_out_i_1_n_0;
  wire clk_status;
  wire clk_status_i_1_n_0;
  wire [31:0]count;
  wire count0_carry__0_n_0;
  wire count0_carry__0_n_1;
  wire count0_carry__0_n_2;
  wire count0_carry__0_n_3;
  wire count0_carry__1_n_0;
  wire count0_carry__1_n_1;
  wire count0_carry__1_n_2;
  wire count0_carry__1_n_3;
  wire count0_carry__2_n_0;
  wire count0_carry__2_n_1;
  wire count0_carry__2_n_2;
  wire count0_carry__2_n_3;
  wire count0_carry__3_n_0;
  wire count0_carry__3_n_1;
  wire count0_carry__3_n_2;
  wire count0_carry__3_n_3;
  wire count0_carry__4_n_0;
  wire count0_carry__4_n_1;
  wire count0_carry__4_n_2;
  wire count0_carry__4_n_3;
  wire count0_carry__5_n_0;
  wire count0_carry__5_n_1;
  wire count0_carry__5_n_2;
  wire count0_carry__5_n_3;
  wire count0_carry__6_n_2;
  wire count0_carry__6_n_3;
  wire count0_carry_n_0;
  wire count0_carry_n_1;
  wire count0_carry_n_2;
  wire count0_carry_n_3;
  wire \count[31]_i_1_n_0 ;
  wire \count[31]_i_2_n_0 ;
  wire \count[31]_i_3_n_0 ;
  wire \count[31]_i_4_n_0 ;
  wire \count[31]_i_5_n_0 ;
  wire \count[31]_i_6_n_0 ;
  wire \count[31]_i_7_n_0 ;
  wire \count[31]_i_8_n_0 ;
  wire \count[31]_i_9_n_0 ;
  wire [0:0]count_0;
  wire [31:1]data0;
  wire [3:2]NLW_count0_carry__6_CO_UNCONNECTED;
  wire [3:3]NLW_count0_carry__6_O_UNCONNECTED;

  LUT6 #(
    .INIT(64'hFFFFFFFE00000002)) 
    Clk_out_i_1
       (.I0(clk_status),
        .I1(\count[31]_i_2_n_0 ),
        .I2(\count[31]_i_3_n_0 ),
        .I3(\count[31]_i_4_n_0 ),
        .I4(\count[31]_i_5_n_0 ),
        .I5(CLK),
        .O(Clk_out_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    Clk_out_reg
       (.C(Clk_IBUF_BUFG),
        .CE(1'b1),
        .D(Clk_out_i_1_n_0),
        .Q(CLK),
        .R(1'b0));
  LUT5 #(
    .INIT(32'hFFFE0001)) 
    clk_status_i_1
       (.I0(\count[31]_i_5_n_0 ),
        .I1(\count[31]_i_4_n_0 ),
        .I2(\count[31]_i_3_n_0 ),
        .I3(\count[31]_i_2_n_0 ),
        .I4(clk_status),
        .O(clk_status_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    clk_status_reg
       (.C(Clk_IBUF_BUFG),
        .CE(1'b1),
        .D(clk_status_i_1_n_0),
        .Q(clk_status),
        .R(1'b0));
  CARRY4 count0_carry
       (.CI(1'b0),
        .CO({count0_carry_n_0,count0_carry_n_1,count0_carry_n_2,count0_carry_n_3}),
        .CYINIT(count[0]),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(data0[4:1]),
        .S(count[4:1]));
  CARRY4 count0_carry__0
       (.CI(count0_carry_n_0),
        .CO({count0_carry__0_n_0,count0_carry__0_n_1,count0_carry__0_n_2,count0_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(data0[8:5]),
        .S(count[8:5]));
  CARRY4 count0_carry__1
       (.CI(count0_carry__0_n_0),
        .CO({count0_carry__1_n_0,count0_carry__1_n_1,count0_carry__1_n_2,count0_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(data0[12:9]),
        .S(count[12:9]));
  CARRY4 count0_carry__2
       (.CI(count0_carry__1_n_0),
        .CO({count0_carry__2_n_0,count0_carry__2_n_1,count0_carry__2_n_2,count0_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(data0[16:13]),
        .S(count[16:13]));
  CARRY4 count0_carry__3
       (.CI(count0_carry__2_n_0),
        .CO({count0_carry__3_n_0,count0_carry__3_n_1,count0_carry__3_n_2,count0_carry__3_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(data0[20:17]),
        .S(count[20:17]));
  CARRY4 count0_carry__4
       (.CI(count0_carry__3_n_0),
        .CO({count0_carry__4_n_0,count0_carry__4_n_1,count0_carry__4_n_2,count0_carry__4_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(data0[24:21]),
        .S(count[24:21]));
  CARRY4 count0_carry__5
       (.CI(count0_carry__4_n_0),
        .CO({count0_carry__5_n_0,count0_carry__5_n_1,count0_carry__5_n_2,count0_carry__5_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(data0[28:25]),
        .S(count[28:25]));
  CARRY4 count0_carry__6
       (.CI(count0_carry__5_n_0),
        .CO({NLW_count0_carry__6_CO_UNCONNECTED[3:2],count0_carry__6_n_2,count0_carry__6_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({NLW_count0_carry__6_O_UNCONNECTED[3],data0[31:29]}),
        .S({1'b0,count[31:29]}));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \count[0]_i_1 
       (.I0(count[0]),
        .O(count_0));
  LUT4 #(
    .INIT(16'h0001)) 
    \count[31]_i_1 
       (.I0(\count[31]_i_2_n_0 ),
        .I1(\count[31]_i_3_n_0 ),
        .I2(\count[31]_i_4_n_0 ),
        .I3(\count[31]_i_5_n_0 ),
        .O(\count[31]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \count[31]_i_2 
       (.I0(count[10]),
        .I1(count[11]),
        .I2(count[8]),
        .I3(count[9]),
        .I4(\count[31]_i_6_n_0 ),
        .O(\count[31]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT5 #(
    .INIT(32'hFFFFFEFF)) 
    \count[31]_i_3 
       (.I0(count[2]),
        .I1(count[3]),
        .I2(count[0]),
        .I3(count[1]),
        .I4(\count[31]_i_7_n_0 ),
        .O(\count[31]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \count[31]_i_4 
       (.I0(count[26]),
        .I1(count[27]),
        .I2(count[24]),
        .I3(count[25]),
        .I4(\count[31]_i_8_n_0 ),
        .O(\count[31]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \count[31]_i_5 
       (.I0(count[18]),
        .I1(count[19]),
        .I2(count[16]),
        .I3(count[17]),
        .I4(\count[31]_i_9_n_0 ),
        .O(\count[31]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \count[31]_i_6 
       (.I0(count[13]),
        .I1(count[12]),
        .I2(count[15]),
        .I3(count[14]),
        .O(\count[31]_i_6_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \count[31]_i_7 
       (.I0(count[5]),
        .I1(count[4]),
        .I2(count[7]),
        .I3(count[6]),
        .O(\count[31]_i_7_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \count[31]_i_8 
       (.I0(count[29]),
        .I1(count[28]),
        .I2(count[31]),
        .I3(count[30]),
        .O(\count[31]_i_8_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \count[31]_i_9 
       (.I0(count[21]),
        .I1(count[20]),
        .I2(count[23]),
        .I3(count[22]),
        .O(\count[31]_i_9_n_0 ));
  FDRE #(
    .INIT(1'b1)) 
    \count_reg[0] 
       (.C(Clk_IBUF_BUFG),
        .CE(1'b1),
        .D(count_0),
        .Q(count[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[10] 
       (.C(Clk_IBUF_BUFG),
        .CE(1'b1),
        .D(data0[10]),
        .Q(count[10]),
        .R(\count[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[11] 
       (.C(Clk_IBUF_BUFG),
        .CE(1'b1),
        .D(data0[11]),
        .Q(count[11]),
        .R(\count[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[12] 
       (.C(Clk_IBUF_BUFG),
        .CE(1'b1),
        .D(data0[12]),
        .Q(count[12]),
        .R(\count[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[13] 
       (.C(Clk_IBUF_BUFG),
        .CE(1'b1),
        .D(data0[13]),
        .Q(count[13]),
        .R(\count[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[14] 
       (.C(Clk_IBUF_BUFG),
        .CE(1'b1),
        .D(data0[14]),
        .Q(count[14]),
        .R(\count[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[15] 
       (.C(Clk_IBUF_BUFG),
        .CE(1'b1),
        .D(data0[15]),
        .Q(count[15]),
        .R(\count[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[16] 
       (.C(Clk_IBUF_BUFG),
        .CE(1'b1),
        .D(data0[16]),
        .Q(count[16]),
        .R(\count[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[17] 
       (.C(Clk_IBUF_BUFG),
        .CE(1'b1),
        .D(data0[17]),
        .Q(count[17]),
        .R(\count[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[18] 
       (.C(Clk_IBUF_BUFG),
        .CE(1'b1),
        .D(data0[18]),
        .Q(count[18]),
        .R(\count[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[19] 
       (.C(Clk_IBUF_BUFG),
        .CE(1'b1),
        .D(data0[19]),
        .Q(count[19]),
        .R(\count[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[1] 
       (.C(Clk_IBUF_BUFG),
        .CE(1'b1),
        .D(data0[1]),
        .Q(count[1]),
        .R(\count[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[20] 
       (.C(Clk_IBUF_BUFG),
        .CE(1'b1),
        .D(data0[20]),
        .Q(count[20]),
        .R(\count[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[21] 
       (.C(Clk_IBUF_BUFG),
        .CE(1'b1),
        .D(data0[21]),
        .Q(count[21]),
        .R(\count[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[22] 
       (.C(Clk_IBUF_BUFG),
        .CE(1'b1),
        .D(data0[22]),
        .Q(count[22]),
        .R(\count[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[23] 
       (.C(Clk_IBUF_BUFG),
        .CE(1'b1),
        .D(data0[23]),
        .Q(count[23]),
        .R(\count[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[24] 
       (.C(Clk_IBUF_BUFG),
        .CE(1'b1),
        .D(data0[24]),
        .Q(count[24]),
        .R(\count[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[25] 
       (.C(Clk_IBUF_BUFG),
        .CE(1'b1),
        .D(data0[25]),
        .Q(count[25]),
        .R(\count[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[26] 
       (.C(Clk_IBUF_BUFG),
        .CE(1'b1),
        .D(data0[26]),
        .Q(count[26]),
        .R(\count[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[27] 
       (.C(Clk_IBUF_BUFG),
        .CE(1'b1),
        .D(data0[27]),
        .Q(count[27]),
        .R(\count[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[28] 
       (.C(Clk_IBUF_BUFG),
        .CE(1'b1),
        .D(data0[28]),
        .Q(count[28]),
        .R(\count[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[29] 
       (.C(Clk_IBUF_BUFG),
        .CE(1'b1),
        .D(data0[29]),
        .Q(count[29]),
        .R(\count[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[2] 
       (.C(Clk_IBUF_BUFG),
        .CE(1'b1),
        .D(data0[2]),
        .Q(count[2]),
        .R(\count[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[30] 
       (.C(Clk_IBUF_BUFG),
        .CE(1'b1),
        .D(data0[30]),
        .Q(count[30]),
        .R(\count[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[31] 
       (.C(Clk_IBUF_BUFG),
        .CE(1'b1),
        .D(data0[31]),
        .Q(count[31]),
        .R(\count[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[3] 
       (.C(Clk_IBUF_BUFG),
        .CE(1'b1),
        .D(data0[3]),
        .Q(count[3]),
        .R(\count[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[4] 
       (.C(Clk_IBUF_BUFG),
        .CE(1'b1),
        .D(data0[4]),
        .Q(count[4]),
        .R(\count[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[5] 
       (.C(Clk_IBUF_BUFG),
        .CE(1'b1),
        .D(data0[5]),
        .Q(count[5]),
        .R(\count[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[6] 
       (.C(Clk_IBUF_BUFG),
        .CE(1'b1),
        .D(data0[6]),
        .Q(count[6]),
        .R(\count[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[7] 
       (.C(Clk_IBUF_BUFG),
        .CE(1'b1),
        .D(data0[7]),
        .Q(count[7]),
        .R(\count[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[8] 
       (.C(Clk_IBUF_BUFG),
        .CE(1'b1),
        .D(data0[8]),
        .Q(count[8]),
        .R(\count[31]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[9] 
       (.C(Clk_IBUF_BUFG),
        .CE(1'b1),
        .D(data0[9]),
        .Q(count[9]),
        .R(\count[31]_i_1_n_0 ));
endmodule
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

endmodule
`endif
