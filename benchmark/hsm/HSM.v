module hsm (
  input               io_clk,
  input               io_reset,
  input               io_enable,
  input               io_pt1_valid,
  output reg          io_pt1_ready,
  input      [31:0]   io_pt1_payload,
  input               io_pt2_valid,
  output reg          io_pt2_ready,
  input      [31:0]   io_pt2_payload,
  input               io_key1_valid,
  output reg          io_key1_ready,
  input      [31:0]   io_key1_payload,
  input               io_key2_valid,
  output reg          io_key2_ready,
  input      [31:0]   io_key2_payload,
  input      [27:0]   io_m,
  output reg          io_ct1_valid,
  input               io_ct1_ready,
  output reg [31:0]   io_ct1_payload,
  output reg          io_ct2_valid,
  input               io_ct2_ready,
  output reg [31:0]   io_ct2_payload,
  output reg          io_done
);
  localparam States2_sIdle = 2'd0;
  localparam States2_sInit = 2'd1;
  localparam States2_sRound = 2'd2;
  localparam States2_sDone = 2'd3;

  reg        [7:0]    r_sbox_io_sbIn0;
  reg        [7:0]    r_sbox_io_sbIn1;
  wire       [7:0]    r_addroundkey1_io_b;
  wire       [7:0]    r_addroundkey2_io_b;
  wire       [7:0]    r_sbox_io_sbOut0;
  wire       [7:0]    r_sbox_io_sbOut1;
  wire       [7:0]    r_mixcolumns1_io_mcOut1;
  wire       [7:0]    r_mixcolumns1_io_mcOut2;
  wire       [7:0]    r_mixcolumns1_io_mcOut3;
  wire       [7:0]    r_mixcolumns1_io_mcOut4;
  wire       [7:0]    r_mixcolumns2_io_mcOut1;
  wire       [7:0]    r_mixcolumns2_io_mcOut2;
  wire       [7:0]    r_mixcolumns2_io_mcOut3;
  wire       [7:0]    r_mixcolumns2_io_mcOut4;
  wire       [3:0]    _zz_r_round_valueNext;
  wire       [0:0]    _zz_r_round_valueNext_1;
  wire       [1:0]    _zz_r_control1_valueNext;
  wire       [0:0]    _zz_r_control1_valueNext_1;
  wire       [1:0]    _zz_r_control2_valueNext;
  wire       [0:0]    _zz_r_control2_valueNext_1;
  wire       [4:0]    _zz_r_control_valueNext;
  wire       [0:0]    _zz_r_control_valueNext_1;
  wire       [7:0]    _zz_r_roundConstant;
  reg        [7:0]    _zz_io_ct1_payload;
  wire       [1:0]    _zz_io_ct1_payload_1;
  reg        [7:0]    _zz_io_ct1_payload_2;
  wire       [1:0]    _zz_io_ct1_payload_3;
  reg        [7:0]    _zz_io_ct1_payload_4;
  wire       [1:0]    _zz_io_ct1_payload_5;
  reg        [7:0]    _zz_io_ct1_payload_6;
  wire       [1:0]    _zz_io_ct1_payload_7;
  reg        [7:0]    _zz_io_ct2_payload;
  wire       [1:0]    _zz_io_ct2_payload_1;
  reg        [7:0]    _zz_io_ct2_payload_2;
  wire       [1:0]    _zz_io_ct2_payload_3;
  reg        [7:0]    _zz_io_ct2_payload_4;
  wire       [1:0]    _zz_io_ct2_payload_5;
  reg        [7:0]    _zz_io_ct2_payload_6;
  wire       [1:0]    _zz_io_ct2_payload_7;
  reg        [7:0]    r_stateReg1_0_0;
  reg        [7:0]    r_stateReg1_0_1;
  reg        [7:0]    r_stateReg1_0_2;
  reg        [7:0]    r_stateReg1_0_3;
  reg        [7:0]    r_stateReg1_1_0;
  reg        [7:0]    r_stateReg1_1_1;
  reg        [7:0]    r_stateReg1_1_2;
  reg        [7:0]    r_stateReg1_1_3;
  reg        [7:0]    r_stateReg1_2_0;
  reg        [7:0]    r_stateReg1_2_1;
  reg        [7:0]    r_stateReg1_2_2;
  reg        [7:0]    r_stateReg1_2_3;
  reg        [7:0]    r_stateReg1_3_0;
  reg        [7:0]    r_stateReg1_3_1;
  reg        [7:0]    r_stateReg1_3_2;
  reg        [7:0]    r_stateReg1_3_3;
  reg        [7:0]    r_stateReg2_0_0;
  reg        [7:0]    r_stateReg2_0_1;
  reg        [7:0]    r_stateReg2_0_2;
  reg        [7:0]    r_stateReg2_0_3;
  reg        [7:0]    r_stateReg2_1_0;
  reg        [7:0]    r_stateReg2_1_1;
  reg        [7:0]    r_stateReg2_1_2;
  reg        [7:0]    r_stateReg2_1_3;
  reg        [7:0]    r_stateReg2_2_0;
  reg        [7:0]    r_stateReg2_2_1;
  reg        [7:0]    r_stateReg2_2_2;
  reg        [7:0]    r_stateReg2_2_3;
  reg        [7:0]    r_stateReg2_3_0;
  reg        [7:0]    r_stateReg2_3_1;
  reg        [7:0]    r_stateReg2_3_2;
  reg        [7:0]    r_stateReg2_3_3;
  reg        [7:0]    r_keyReg1_0_0;
  reg        [7:0]    r_keyReg1_0_1;
  reg        [7:0]    r_keyReg1_0_2;
  reg        [7:0]    r_keyReg1_0_3;
  reg        [7:0]    r_keyReg1_1_0;
  reg        [7:0]    r_keyReg1_1_1;
  reg        [7:0]    r_keyReg1_1_2;
  reg        [7:0]    r_keyReg1_1_3;
  reg        [7:0]    r_keyReg1_2_0;
  reg        [7:0]    r_keyReg1_2_1;
  reg        [7:0]    r_keyReg1_2_2;
  reg        [7:0]    r_keyReg1_2_3;
  reg        [7:0]    r_keyReg1_3_0;
  reg        [7:0]    r_keyReg1_3_1;
  reg        [7:0]    r_keyReg1_3_2;
  reg        [7:0]    r_keyReg1_3_3;
  reg        [7:0]    r_keyReg2_0_0;
  reg        [7:0]    r_keyReg2_0_1;
  reg        [7:0]    r_keyReg2_0_2;
  reg        [7:0]    r_keyReg2_0_3;
  reg        [7:0]    r_keyReg2_1_0;
  reg        [7:0]    r_keyReg2_1_1;
  reg        [7:0]    r_keyReg2_1_2;
  reg        [7:0]    r_keyReg2_1_3;
  reg        [7:0]    r_keyReg2_2_0;
  reg        [7:0]    r_keyReg2_2_1;
  reg        [7:0]    r_keyReg2_2_2;
  reg        [7:0]    r_keyReg2_2_3;
  reg        [7:0]    r_keyReg2_3_0;
  reg        [7:0]    r_keyReg2_3_1;
  reg        [7:0]    r_keyReg2_3_2;
  reg        [7:0]    r_keyReg2_3_3;
  reg        [1:0]    r_fsmState;
  reg                 r_round_willIncrement;
  reg                 r_round_willClear;
  reg        [3:0]    r_round_valueNext;
  reg        [3:0]    r_round_value;
  wire                r_round_willOverflowIfInc;
  wire                r_round_willOverflow;
  reg                 r_control1_willIncrement;
  reg                 r_control1_willClear;
  reg        [1:0]    r_control1_valueNext;
  reg        [1:0]    r_control1_value;
  wire                r_control1_willOverflowIfInc;
  wire                r_control1_willOverflow;
  reg                 r_control2_willIncrement;
  reg                 r_control2_willClear;
  reg        [1:0]    r_control2_valueNext;
  reg        [1:0]    r_control2_value;
  wire                r_control2_willOverflowIfInc;
  wire                r_control2_willOverflow;
  reg                 r_control_willIncrement;
  reg                 r_control_willClear;
  reg        [4:0]    r_control_valueNext;
  reg        [4:0]    r_control_value;
  wire                r_control_willOverflowIfInc;
  wire                r_control_willOverflow;
  reg        [7:0]    r_roundConstant;
  wire                when_AES_Masked_l44;
  reg        [7:0]    r_rc;
  reg                 r_stateRotation;
  reg                 r_shiftRowsRotation;
  reg                 r_mixColumnsRotation;
  reg                 r_keyRotation;
  reg                 r_keyRotation2;
  reg                 r_keySboxRotation;
  reg                 r_keyRCRotation;
  wire                r_finalKeyAdd;
  wire                r_finalRound;
  wire                when_AES_Masked_l83;
  wire                when_AES_Masked_l336;
  wire                io_pt1_fire;
  wire                io_key1_fire;
  wire                io_pt2_fire;
  wire                io_key2_fire;
  wire                when_AES_Masked_l344;
  wire                io_pt1_fire_1;
  wire                io_key1_fire_1;
  wire                when_AES_Masked_l348;
  wire       [3:0]    _zz_1;
  wire       [7:0]    _zz_r_stateReg1_0_0;
  wire       [3:0]    _zz_2;
  wire       [7:0]    _zz_r_stateReg1_1_0;
  wire       [3:0]    _zz_3;
  wire       [7:0]    _zz_r_stateReg1_2_0;
  wire       [3:0]    _zz_4;
  wire       [7:0]    _zz_r_stateReg1_3_0;
  wire       [3:0]    _zz_5;
  wire       [7:0]    _zz_r_keyReg1_0_0;
  wire       [3:0]    _zz_6;
  wire       [7:0]    _zz_r_keyReg1_1_0;
  wire       [3:0]    _zz_7;
  wire       [7:0]    _zz_r_keyReg1_2_0;
  wire       [3:0]    _zz_8;
  wire       [7:0]    _zz_r_keyReg1_3_0;
  wire                io_pt2_fire_1;
  wire                io_key2_fire_1;
  wire                when_AES_Masked_l359;
  wire       [3:0]    _zz_9;
  wire       [7:0]    _zz_r_keyReg2_0_0;
  wire       [3:0]    _zz_10;
  wire       [7:0]    _zz_r_keyReg2_1_0;
  wire       [3:0]    _zz_11;
  wire       [7:0]    _zz_r_keyReg2_2_0;
  wire       [3:0]    _zz_12;
  wire       [7:0]    _zz_r_keyReg2_3_0;
  wire       [3:0]    _zz_13;
  wire       [7:0]    _zz_r_stateReg2_0_0;
  wire       [3:0]    _zz_14;
  wire       [7:0]    _zz_r_stateReg2_1_0;
  wire       [3:0]    _zz_15;
  wire       [7:0]    _zz_r_stateReg2_2_0;
  wire       [3:0]    _zz_16;
  wire       [7:0]    _zz_r_stateReg2_3_0;
  wire                when_AES_Masked_l372;
  wire                when_AES_Masked_l381;
  wire                when_AES_Masked_l383;
  wire                when_AES_Masked_l388;
  wire                when_AES_Masked_l391;
  wire                when_AES_Masked_l394;
  wire                when_AES_Masked_l396;
  wire                when_AES_Masked_l400;
  wire                when_AES_Masked_l403;
  wire                when_AES_Masked_l406;
  wire                when_AES_Masked_l416;
  wire                io_ct1_fire;
  wire                io_ct2_fire;
  wire                when_AES_Masked_l433;
  `ifndef SYNTHESIS
  reg [47:0] r_fsmState_string;
  `endif


  assign _zz_r_round_valueNext_1 = r_round_willIncrement;
  assign _zz_r_round_valueNext = {3'd0, _zz_r_round_valueNext_1};
  assign _zz_r_control1_valueNext_1 = r_control1_willIncrement;
  assign _zz_r_control1_valueNext = {1'd0, _zz_r_control1_valueNext_1};
  assign _zz_r_control2_valueNext_1 = r_control2_willIncrement;
  assign _zz_r_control2_valueNext = {1'd0, _zz_r_control2_valueNext_1};
  assign _zz_r_control_valueNext_1 = r_control_willIncrement;
  assign _zz_r_control_valueNext = {4'd0, _zz_r_control_valueNext_1};
  assign _zz_r_roundConstant = (r_roundConstant <<< 1);
  assign _zz_io_ct1_payload_1 = r_control1_value[1 : 0];
  assign _zz_io_ct1_payload_3 = r_control1_value[1 : 0];
  assign _zz_io_ct1_payload_5 = r_control1_value[1 : 0];
  assign _zz_io_ct1_payload_7 = r_control1_value[1 : 0];
  assign _zz_io_ct2_payload_1 = r_control2_value[1 : 0];
  assign _zz_io_ct2_payload_3 = r_control2_value[1 : 0];
  assign _zz_io_ct2_payload_5 = r_control2_value[1 : 0];
  assign _zz_io_ct2_payload_7 = r_control2_value[1 : 0];
  AddRoundKey r_addroundkey1 (
    .io_a    (r_stateReg1_0_0[7:0]      ), //i
    .io_k    (r_keyReg1_0_0[7:0]        ), //i
    .io_b    (r_addroundkey1_io_b[7:0]  )  //o
  );
  AddRoundKey r_addroundkey2 (
    .io_a    (r_stateReg2_0_0[7:0]      ), //i
    .io_k    (r_keyReg2_0_0[7:0]        ), //i
    .io_b    (r_addroundkey2_io_b[7:0]  )  //o
  );
  SBoxMasked r_sbox (
    .io_clk        (io_clk                 ), //i
    .io_reset      (io_reset               ), //i
    .io_sbIn0      (r_sbox_io_sbIn0[7:0]   ), //i
    .io_sbIn1      (r_sbox_io_sbIn1[7:0]   ), //i
    .io_m          (io_m[27:0]             ), //i
    .io_sbOut0     (r_sbox_io_sbOut0[7:0]  ), //o
    .io_sbOut1     (r_sbox_io_sbOut1[7:0]  ), //o
    .io_clk_1      (io_clk                 ), //i
    .io_reset_1    (io_reset               )  //i
  );
  MixColumns r_mixcolumns1 (
    .io_mcIn1     (r_stateReg1_0_0[7:0]          ), //i
    .io_mcIn2     (r_stateReg1_1_0[7:0]          ), //i
    .io_mcIn3     (r_stateReg1_2_0[7:0]          ), //i
    .io_mcIn4     (r_stateReg1_3_0[7:0]          ), //i
    .io_mcOut1    (r_mixcolumns1_io_mcOut1[7:0]  ), //o
    .io_mcOut2    (r_mixcolumns1_io_mcOut2[7:0]  ), //o
    .io_mcOut3    (r_mixcolumns1_io_mcOut3[7:0]  ), //o
    .io_mcOut4    (r_mixcolumns1_io_mcOut4[7:0]  )  //o
  );
  MixColumns r_mixcolumns2 (
    .io_mcIn1     (r_stateReg2_0_0[7:0]          ), //i
    .io_mcIn2     (r_stateReg2_1_0[7:0]          ), //i
    .io_mcIn3     (r_stateReg2_2_0[7:0]          ), //i
    .io_mcIn4     (r_stateReg2_3_0[7:0]          ), //i
    .io_mcOut1    (r_mixcolumns2_io_mcOut1[7:0]  ), //o
    .io_mcOut2    (r_mixcolumns2_io_mcOut2[7:0]  ), //o
    .io_mcOut3    (r_mixcolumns2_io_mcOut3[7:0]  ), //o
    .io_mcOut4    (r_mixcolumns2_io_mcOut4[7:0]  )  //o
  );
  always @(*) begin
    case(_zz_io_ct1_payload_1)
      2'b00 : begin
        _zz_io_ct1_payload = r_stateReg1_0_0;
      end
      2'b01 : begin
        _zz_io_ct1_payload = r_stateReg1_0_1;
      end
      2'b10 : begin
        _zz_io_ct1_payload = r_stateReg1_0_2;
      end
      default : begin
        _zz_io_ct1_payload = r_stateReg1_0_3;
      end
    endcase
  end

  always @(*) begin
    case(_zz_io_ct1_payload_3)
      2'b00 : begin
        _zz_io_ct1_payload_2 = r_stateReg1_1_0;
      end
      2'b01 : begin
        _zz_io_ct1_payload_2 = r_stateReg1_1_1;
      end
      2'b10 : begin
        _zz_io_ct1_payload_2 = r_stateReg1_1_2;
      end
      default : begin
        _zz_io_ct1_payload_2 = r_stateReg1_1_3;
      end
    endcase
  end

  always @(*) begin
    case(_zz_io_ct1_payload_5)
      2'b00 : begin
        _zz_io_ct1_payload_4 = r_stateReg1_2_0;
      end
      2'b01 : begin
        _zz_io_ct1_payload_4 = r_stateReg1_2_1;
      end
      2'b10 : begin
        _zz_io_ct1_payload_4 = r_stateReg1_2_2;
      end
      default : begin
        _zz_io_ct1_payload_4 = r_stateReg1_2_3;
      end
    endcase
  end

  always @(*) begin
    case(_zz_io_ct1_payload_7)
      2'b00 : begin
        _zz_io_ct1_payload_6 = r_stateReg1_3_0;
      end
      2'b01 : begin
        _zz_io_ct1_payload_6 = r_stateReg1_3_1;
      end
      2'b10 : begin
        _zz_io_ct1_payload_6 = r_stateReg1_3_2;
      end
      default : begin
        _zz_io_ct1_payload_6 = r_stateReg1_3_3;
      end
    endcase
  end

  always @(*) begin
    case(_zz_io_ct2_payload_1)
      2'b00 : begin
        _zz_io_ct2_payload = r_stateReg2_0_0;
      end
      2'b01 : begin
        _zz_io_ct2_payload = r_stateReg2_0_1;
      end
      2'b10 : begin
        _zz_io_ct2_payload = r_stateReg2_0_2;
      end
      default : begin
        _zz_io_ct2_payload = r_stateReg2_0_3;
      end
    endcase
  end

  always @(*) begin
    case(_zz_io_ct2_payload_3)
      2'b00 : begin
        _zz_io_ct2_payload_2 = r_stateReg2_1_0;
      end
      2'b01 : begin
        _zz_io_ct2_payload_2 = r_stateReg2_1_1;
      end
      2'b10 : begin
        _zz_io_ct2_payload_2 = r_stateReg2_1_2;
      end
      default : begin
        _zz_io_ct2_payload_2 = r_stateReg2_1_3;
      end
    endcase
  end

  always @(*) begin
    case(_zz_io_ct2_payload_5)
      2'b00 : begin
        _zz_io_ct2_payload_4 = r_stateReg2_2_0;
      end
      2'b01 : begin
        _zz_io_ct2_payload_4 = r_stateReg2_2_1;
      end
      2'b10 : begin
        _zz_io_ct2_payload_4 = r_stateReg2_2_2;
      end
      default : begin
        _zz_io_ct2_payload_4 = r_stateReg2_2_3;
      end
    endcase
  end

  always @(*) begin
    case(_zz_io_ct2_payload_7)
      2'b00 : begin
        _zz_io_ct2_payload_6 = r_stateReg2_3_0;
      end
      2'b01 : begin
        _zz_io_ct2_payload_6 = r_stateReg2_3_1;
      end
      2'b10 : begin
        _zz_io_ct2_payload_6 = r_stateReg2_3_2;
      end
      default : begin
        _zz_io_ct2_payload_6 = r_stateReg2_3_3;
      end
    endcase
  end

  `ifndef SYNTHESIS
  always @(*) begin
    case(r_fsmState)
      States2_sIdle : r_fsmState_string = "sIdle ";
      States2_sInit : r_fsmState_string = "sInit ";
      States2_sRound : r_fsmState_string = "sRound";
      States2_sDone : r_fsmState_string = "sDone ";
      default : r_fsmState_string = "??????";
    endcase
  end
  `endif

  always @(*) begin
    r_round_willIncrement = 1'b0;
    if(r_control_willOverflow) begin
      r_round_willIncrement = 1'b1;
    end
  end

  always @(*) begin
    r_round_willClear = 1'b0;
    case(r_fsmState)
      States2_sIdle : begin
        r_round_willClear = 1'b1;
      end
      States2_sInit : begin
      end
      States2_sRound : begin
      end
      default : begin
      end
    endcase
  end

  assign r_round_willOverflowIfInc = (r_round_value == 4'b1011);
  assign r_round_willOverflow = (r_round_willOverflowIfInc && r_round_willIncrement);
  always @(*) begin
    if(r_round_willOverflow) begin
      r_round_valueNext = 4'b0001;
    end else begin
      r_round_valueNext = (r_round_value + _zz_r_round_valueNext);
    end
    if(r_round_willClear) begin
      r_round_valueNext = 4'b0001;
    end
  end

  always @(*) begin
    r_control1_willIncrement = 1'b0;
    case(r_fsmState)
      States2_sIdle : begin
      end
      States2_sInit : begin
        if(when_AES_Masked_l348) begin
          r_control1_willIncrement = 1'b1;
        end
      end
      States2_sRound : begin
      end
      default : begin
        if(io_ct1_fire) begin
          r_control1_willIncrement = 1'b1;
        end
      end
    endcase
  end

  always @(*) begin
    r_control1_willClear = 1'b0;
    case(r_fsmState)
      States2_sIdle : begin
        r_control1_willClear = 1'b1;
      end
      States2_sInit : begin
      end
      States2_sRound : begin
      end
      default : begin
      end
    endcase
  end

  assign r_control1_willOverflowIfInc = (r_control1_value == 2'b11);
  assign r_control1_willOverflow = (r_control1_willOverflowIfInc && r_control1_willIncrement);
  always @(*) begin
    r_control1_valueNext = (r_control1_value + _zz_r_control1_valueNext);
    if(r_control1_willClear) begin
      r_control1_valueNext = 2'b00;
    end
  end

  always @(*) begin
    r_control2_willIncrement = 1'b0;
    case(r_fsmState)
      States2_sIdle : begin
      end
      States2_sInit : begin
        if(when_AES_Masked_l359) begin
          r_control2_willIncrement = 1'b1;
        end
      end
      States2_sRound : begin
      end
      default : begin
        if(!io_ct1_fire) begin
          if(io_ct2_fire) begin
            r_control2_willIncrement = 1'b1;
          end
        end
      end
    endcase
  end

  always @(*) begin
    r_control2_willClear = 1'b0;
    case(r_fsmState)
      States2_sIdle : begin
        r_control2_willClear = 1'b1;
      end
      States2_sInit : begin
      end
      States2_sRound : begin
      end
      default : begin
      end
    endcase
  end

  assign r_control2_willOverflowIfInc = (r_control2_value == 2'b11);
  assign r_control2_willOverflow = (r_control2_willOverflowIfInc && r_control2_willIncrement);
  always @(*) begin
    r_control2_valueNext = (r_control2_value + _zz_r_control2_valueNext);
    if(r_control2_willClear) begin
      r_control2_valueNext = 2'b00;
    end
  end

  always @(*) begin
    r_control_willIncrement = 1'b0;
    case(r_fsmState)
      States2_sIdle : begin
      end
      States2_sInit : begin
        if(when_AES_Masked_l344) begin
          r_control_willIncrement = 1'b1;
        end
      end
      States2_sRound : begin
        r_control_willIncrement = 1'b1;
      end
      default : begin
        if(io_ct1_fire) begin
          r_control_willIncrement = 1'b1;
        end else begin
          if(io_ct2_fire) begin
            r_control_willIncrement = 1'b1;
          end
        end
      end
    endcase
  end

  always @(*) begin
    r_control_willClear = 1'b0;
    case(r_fsmState)
      States2_sIdle : begin
        r_control_willClear = 1'b1;
      end
      States2_sInit : begin
        if(when_AES_Masked_l372) begin
          r_control_willClear = 1'b1;
        end
      end
      States2_sRound : begin
        if(when_AES_Masked_l381) begin
          if(when_AES_Masked_l383) begin
            r_control_willClear = 1'b1;
          end
        end
      end
      default : begin
      end
    endcase
  end

  assign r_control_willOverflowIfInc = (r_control_value == 5'h18);
  assign r_control_willOverflow = (r_control_willOverflowIfInc && r_control_willIncrement);
  always @(*) begin
    if(r_control_willOverflow) begin
      r_control_valueNext = 5'h0;
    end else begin
      r_control_valueNext = (r_control_value + _zz_r_control_valueNext);
    end
    if(r_control_willClear) begin
      r_control_valueNext = 5'h0;
    end
  end

  assign when_AES_Masked_l44 = (r_roundConstant < 8'h80);
  always @(*) begin
    r_rc = 8'h0;
    case(r_fsmState)
      States2_sIdle : begin
      end
      States2_sInit : begin
      end
      States2_sRound : begin
        if(when_AES_Masked_l403) begin
          r_rc = r_roundConstant;
        end
      end
      default : begin
      end
    endcase
  end

  always @(*) begin
    r_stateRotation = 1'b0;
    case(r_fsmState)
      States2_sIdle : begin
      end
      States2_sInit : begin
      end
      States2_sRound : begin
        if(when_AES_Masked_l381) begin
          r_stateRotation = 1'b1;
        end
      end
      default : begin
      end
    endcase
  end

  always @(*) begin
    r_shiftRowsRotation = 1'b0;
    case(r_fsmState)
      States2_sIdle : begin
      end
      States2_sInit : begin
      end
      States2_sRound : begin
        if(when_AES_Masked_l388) begin
          r_shiftRowsRotation = 1'b1;
        end
      end
      default : begin
      end
    endcase
  end

  always @(*) begin
    r_mixColumnsRotation = 1'b0;
    case(r_fsmState)
      States2_sIdle : begin
      end
      States2_sInit : begin
      end
      States2_sRound : begin
        if(when_AES_Masked_l391) begin
          r_mixColumnsRotation = 1'b1;
        end
      end
      default : begin
      end
    endcase
  end

  always @(*) begin
    r_keyRotation = 1'b0;
    case(r_fsmState)
      States2_sIdle : begin
      end
      States2_sInit : begin
      end
      States2_sRound : begin
        if(when_AES_Masked_l394) begin
          r_keyRotation = 1'b1;
        end
      end
      default : begin
      end
    endcase
  end

  always @(*) begin
    r_keyRotation2 = 1'b0;
    case(r_fsmState)
      States2_sIdle : begin
      end
      States2_sInit : begin
      end
      States2_sRound : begin
        if(when_AES_Masked_l394) begin
          if(when_AES_Masked_l396) begin
            r_keyRotation2 = 1'b1;
          end
        end
      end
      default : begin
      end
    endcase
  end

  always @(*) begin
    r_keySboxRotation = 1'b0;
    case(r_fsmState)
      States2_sIdle : begin
      end
      States2_sInit : begin
      end
      States2_sRound : begin
        if(when_AES_Masked_l400) begin
          r_keySboxRotation = 1'b1;
        end
      end
      default : begin
      end
    endcase
  end

  always @(*) begin
    r_keyRCRotation = 1'b0;
    case(r_fsmState)
      States2_sIdle : begin
      end
      States2_sInit : begin
      end
      States2_sRound : begin
        if(when_AES_Masked_l406) begin
          r_keyRCRotation = 1'b1;
        end
      end
      default : begin
      end
    endcase
  end

  assign r_finalKeyAdd = (r_round_value == 4'b1011);
  assign r_finalRound = (r_round_value == 4'b1010);
  assign when_AES_Masked_l83 = (r_control_value < 5'h10);
  always @(*) begin
    if(when_AES_Masked_l83) begin
      r_sbox_io_sbIn0 = r_addroundkey1_io_b;
    end else begin
      r_sbox_io_sbIn0 = r_keyReg1_1_3;
    end
  end

  always @(*) begin
    if(when_AES_Masked_l83) begin
      r_sbox_io_sbIn1 = r_addroundkey2_io_b;
    end else begin
      r_sbox_io_sbIn1 = r_keyReg2_1_3;
    end
  end

  always @(*) begin
    io_pt1_ready = 1'b0;
    case(r_fsmState)
      States2_sIdle : begin
      end
      States2_sInit : begin
        if(when_AES_Masked_l336) begin
          io_pt1_ready = 1'b1;
        end
      end
      States2_sRound : begin
      end
      default : begin
      end
    endcase
  end

  always @(*) begin
    io_pt2_ready = 1'b0;
    case(r_fsmState)
      States2_sIdle : begin
      end
      States2_sInit : begin
        if(!when_AES_Masked_l336) begin
          io_pt2_ready = 1'b1;
        end
      end
      States2_sRound : begin
      end
      default : begin
      end
    endcase
  end

  always @(*) begin
    io_key1_ready = 1'b0;
    case(r_fsmState)
      States2_sIdle : begin
      end
      States2_sInit : begin
        if(when_AES_Masked_l336) begin
          io_key1_ready = 1'b1;
        end
      end
      States2_sRound : begin
      end
      default : begin
      end
    endcase
  end

  always @(*) begin
    io_key2_ready = 1'b0;
    case(r_fsmState)
      States2_sIdle : begin
      end
      States2_sInit : begin
        if(!when_AES_Masked_l336) begin
          io_key2_ready = 1'b1;
        end
      end
      States2_sRound : begin
      end
      default : begin
      end
    endcase
  end

  always @(*) begin
    io_ct1_valid = 1'b0;
    case(r_fsmState)
      States2_sIdle : begin
      end
      States2_sInit : begin
      end
      States2_sRound : begin
      end
      default : begin
        if(when_AES_Masked_l416) begin
          io_ct1_valid = 1'b1;
        end
      end
    endcase
  end

  always @(*) begin
    io_ct2_valid = 1'b0;
    case(r_fsmState)
      States2_sIdle : begin
      end
      States2_sInit : begin
      end
      States2_sRound : begin
      end
      default : begin
        if(!when_AES_Masked_l416) begin
          io_ct2_valid = 1'b1;
        end
      end
    endcase
  end

  always @(*) begin
    io_ct1_payload = 32'h0;
    case(r_fsmState)
      States2_sIdle : begin
      end
      States2_sInit : begin
      end
      States2_sRound : begin
      end
      default : begin
        if(io_ct1_fire) begin
          io_ct1_payload = {{{_zz_io_ct1_payload,_zz_io_ct1_payload_2},_zz_io_ct1_payload_4},_zz_io_ct1_payload_6};
        end
      end
    endcase
  end

  always @(*) begin
    io_ct2_payload = 32'h0;
    case(r_fsmState)
      States2_sIdle : begin
      end
      States2_sInit : begin
      end
      States2_sRound : begin
      end
      default : begin
        if(!io_ct1_fire) begin
          if(io_ct2_fire) begin
            io_ct2_payload = {{{_zz_io_ct2_payload,_zz_io_ct2_payload_2},_zz_io_ct2_payload_4},_zz_io_ct2_payload_6};
          end
        end
      end
    endcase
  end

  always @(*) begin
    io_done = 1'b0;
    case(r_fsmState)
      States2_sIdle : begin
      end
      States2_sInit : begin
      end
      States2_sRound : begin
      end
      default : begin
        io_done = 1'b1;
      end
    endcase
  end

  assign when_AES_Masked_l336 = (r_control_value < 5'h04);
  assign io_pt1_fire = (io_pt1_valid && io_pt1_ready);
  assign io_key1_fire = (io_key1_valid && io_key1_ready);
  assign io_pt2_fire = (io_pt2_valid && io_pt2_ready);
  assign io_key2_fire = (io_key2_valid && io_key2_ready);
  assign when_AES_Masked_l344 = ((io_pt1_fire && io_key1_fire) || (io_pt2_fire && io_key2_fire));
  assign io_pt1_fire_1 = (io_pt1_valid && io_pt1_ready);
  assign io_key1_fire_1 = (io_key1_valid && io_key1_ready);
  assign when_AES_Masked_l348 = (io_pt1_fire_1 && io_key1_fire_1);
  assign _zz_1 = ({3'd0,1'b1} <<< r_control1_value[1 : 0]);
  assign _zz_r_stateReg1_0_0 = io_pt1_payload[31 : 24];
  assign _zz_2 = ({3'd0,1'b1} <<< r_control1_value[1 : 0]);
  assign _zz_r_stateReg1_1_0 = io_pt1_payload[23 : 16];
  assign _zz_3 = ({3'd0,1'b1} <<< r_control1_value[1 : 0]);
  assign _zz_r_stateReg1_2_0 = io_pt1_payload[15 : 8];
  assign _zz_4 = ({3'd0,1'b1} <<< r_control1_value[1 : 0]);
  assign _zz_r_stateReg1_3_0 = io_pt1_payload[7 : 0];
  assign _zz_5 = ({3'd0,1'b1} <<< r_control1_value[1 : 0]);
  assign _zz_r_keyReg1_0_0 = io_key1_payload[31 : 24];
  assign _zz_6 = ({3'd0,1'b1} <<< r_control1_value[1 : 0]);
  assign _zz_r_keyReg1_1_0 = io_key1_payload[23 : 16];
  assign _zz_7 = ({3'd0,1'b1} <<< r_control1_value[1 : 0]);
  assign _zz_r_keyReg1_2_0 = io_key1_payload[15 : 8];
  assign _zz_8 = ({3'd0,1'b1} <<< r_control1_value[1 : 0]);
  assign _zz_r_keyReg1_3_0 = io_key1_payload[7 : 0];
  assign io_pt2_fire_1 = (io_pt2_valid && io_pt2_ready);
  assign io_key2_fire_1 = (io_key2_valid && io_key2_ready);
  assign when_AES_Masked_l359 = (io_pt2_fire_1 && io_key2_fire_1);
  assign _zz_9 = ({3'd0,1'b1} <<< r_control2_value[1 : 0]);
  assign _zz_r_keyReg2_0_0 = io_key2_payload[31 : 24];
  assign _zz_10 = ({3'd0,1'b1} <<< r_control2_value[1 : 0]);
  assign _zz_r_keyReg2_1_0 = io_key2_payload[23 : 16];
  assign _zz_11 = ({3'd0,1'b1} <<< r_control2_value[1 : 0]);
  assign _zz_r_keyReg2_2_0 = io_key2_payload[15 : 8];
  assign _zz_12 = ({3'd0,1'b1} <<< r_control2_value[1 : 0]);
  assign _zz_r_keyReg2_3_0 = io_key2_payload[7 : 0];
  assign _zz_13 = ({3'd0,1'b1} <<< r_control2_value[1 : 0]);
  assign _zz_r_stateReg2_0_0 = io_pt2_payload[31 : 24];
  assign _zz_14 = ({3'd0,1'b1} <<< r_control2_value[1 : 0]);
  assign _zz_r_stateReg2_1_0 = io_pt2_payload[23 : 16];
  assign _zz_15 = ({3'd0,1'b1} <<< r_control2_value[1 : 0]);
  assign _zz_r_stateReg2_2_0 = io_pt2_payload[15 : 8];
  assign _zz_16 = ({3'd0,1'b1} <<< r_control2_value[1 : 0]);
  assign _zz_r_stateReg2_3_0 = io_pt2_payload[7 : 0];
  assign when_AES_Masked_l372 = (r_control_value == 5'h07);
  assign when_AES_Masked_l381 = (r_control_value < 5'h14);
  assign when_AES_Masked_l383 = ((r_control_value == 5'h0f) && (r_round_value == 4'b1011));
  assign when_AES_Masked_l388 = (r_control_value == 5'h14);
  assign when_AES_Masked_l391 = (5'h14 < r_control_value);
  assign when_AES_Masked_l394 = (r_control_value < 5'h10);
  assign when_AES_Masked_l396 = ((r_control_value < 5'h0c) && (4'b0001 < r_round_value));
  assign when_AES_Masked_l400 = ((5'h10 <= r_control_value) && (r_control_value < 5'h14));
  assign when_AES_Masked_l403 = (r_control_value == 5'h14);
  assign when_AES_Masked_l406 = ((5'h14 <= r_control_value) && (r_control_value < 5'h18));
  assign when_AES_Masked_l416 = (r_control_value < 5'h04);
  assign io_ct1_fire = (io_ct1_valid && io_ct1_ready);
  assign io_ct2_fire = (io_ct2_valid && io_ct2_ready);
  assign when_AES_Masked_l433 = (r_control_value == 5'h08);
  always @(posedge io_clk or posedge io_reset) begin
    if(io_reset) begin
      r_stateReg1_0_0 <= 8'h0;
      r_stateReg1_0_1 <= 8'h0;
      r_stateReg1_0_2 <= 8'h0;
      r_stateReg1_0_3 <= 8'h0;
      r_stateReg1_1_0 <= 8'h0;
      r_stateReg1_1_1 <= 8'h0;
      r_stateReg1_1_2 <= 8'h0;
      r_stateReg1_1_3 <= 8'h0;
      r_stateReg1_2_0 <= 8'h0;
      r_stateReg1_2_1 <= 8'h0;
      r_stateReg1_2_2 <= 8'h0;
      r_stateReg1_2_3 <= 8'h0;
      r_stateReg1_3_0 <= 8'h0;
      r_stateReg1_3_1 <= 8'h0;
      r_stateReg1_3_2 <= 8'h0;
      r_stateReg1_3_3 <= 8'h0;
      r_stateReg2_0_0 <= 8'h0;
      r_stateReg2_0_1 <= 8'h0;
      r_stateReg2_0_2 <= 8'h0;
      r_stateReg2_0_3 <= 8'h0;
      r_stateReg2_1_0 <= 8'h0;
      r_stateReg2_1_1 <= 8'h0;
      r_stateReg2_1_2 <= 8'h0;
      r_stateReg2_1_3 <= 8'h0;
      r_stateReg2_2_0 <= 8'h0;
      r_stateReg2_2_1 <= 8'h0;
      r_stateReg2_2_2 <= 8'h0;
      r_stateReg2_2_3 <= 8'h0;
      r_stateReg2_3_0 <= 8'h0;
      r_stateReg2_3_1 <= 8'h0;
      r_stateReg2_3_2 <= 8'h0;
      r_stateReg2_3_3 <= 8'h0;
      r_keyReg1_0_0 <= 8'h0;
      r_keyReg1_0_1 <= 8'h0;
      r_keyReg1_0_2 <= 8'h0;
      r_keyReg1_0_3 <= 8'h0;
      r_keyReg1_1_0 <= 8'h0;
      r_keyReg1_1_1 <= 8'h0;
      r_keyReg1_1_2 <= 8'h0;
      r_keyReg1_1_3 <= 8'h0;
      r_keyReg1_2_0 <= 8'h0;
      r_keyReg1_2_1 <= 8'h0;
      r_keyReg1_2_2 <= 8'h0;
      r_keyReg1_2_3 <= 8'h0;
      r_keyReg1_3_0 <= 8'h0;
      r_keyReg1_3_1 <= 8'h0;
      r_keyReg1_3_2 <= 8'h0;
      r_keyReg1_3_3 <= 8'h0;
      r_keyReg2_0_0 <= 8'h0;
      r_keyReg2_0_1 <= 8'h0;
      r_keyReg2_0_2 <= 8'h0;
      r_keyReg2_0_3 <= 8'h0;
      r_keyReg2_1_0 <= 8'h0;
      r_keyReg2_1_1 <= 8'h0;
      r_keyReg2_1_2 <= 8'h0;
      r_keyReg2_1_3 <= 8'h0;
      r_keyReg2_2_0 <= 8'h0;
      r_keyReg2_2_1 <= 8'h0;
      r_keyReg2_2_2 <= 8'h0;
      r_keyReg2_2_3 <= 8'h0;
      r_keyReg2_3_0 <= 8'h0;
      r_keyReg2_3_1 <= 8'h0;
      r_keyReg2_3_2 <= 8'h0;
      r_keyReg2_3_3 <= 8'h0;
      r_fsmState <= States2_sIdle;
      r_round_value <= 4'b0001;
      r_control1_value <= 2'b00;
      r_control2_value <= 2'b00;
      r_control_value <= 5'h0;
      r_roundConstant <= 8'h01;
    end else begin
      r_round_value <= r_round_valueNext;
      r_control1_value <= r_control1_valueNext;
      r_control2_value <= r_control2_valueNext;
      r_control_value <= r_control_valueNext;
      if(r_control_willOverflow) begin
        if(when_AES_Masked_l44) begin
          r_roundConstant <= (r_roundConstant <<< 1);
        end else begin
          r_roundConstant <= (_zz_r_roundConstant ^ 8'h1b);
        end
      end
      if(r_stateRotation) begin
        r_stateReg1_0_0 <= r_stateReg1_1_0;
        r_stateReg1_1_0 <= r_stateReg1_2_0;
        r_stateReg1_2_0 <= r_stateReg1_3_0;
        r_stateReg1_3_0 <= r_stateReg1_0_1;
        r_stateReg1_0_1 <= r_stateReg1_1_1;
        r_stateReg1_1_1 <= r_stateReg1_2_1;
        r_stateReg1_2_1 <= r_stateReg1_3_1;
        r_stateReg1_3_1 <= r_stateReg1_0_2;
        r_stateReg1_0_2 <= r_stateReg1_1_2;
        r_stateReg1_1_2 <= r_stateReg1_2_2;
        r_stateReg1_2_2 <= r_stateReg1_3_2;
        r_stateReg1_3_2 <= r_stateReg1_0_3;
        r_stateReg1_0_3 <= r_stateReg1_1_3;
        r_stateReg1_1_3 <= r_stateReg1_2_3;
        r_stateReg1_2_3 <= r_stateReg1_3_3;
        r_stateReg1_3_3 <= r_sbox_io_sbOut0;
        if(r_finalKeyAdd) begin
          r_stateReg1_3_3 <= r_addroundkey1_io_b;
        end
        r_stateReg2_0_0 <= r_stateReg2_1_0;
        r_stateReg2_1_0 <= r_stateReg2_2_0;
        r_stateReg2_2_0 <= r_stateReg2_3_0;
        r_stateReg2_3_0 <= r_stateReg2_0_1;
        r_stateReg2_0_1 <= r_stateReg2_1_1;
        r_stateReg2_1_1 <= r_stateReg2_2_1;
        r_stateReg2_2_1 <= r_stateReg2_3_1;
        r_stateReg2_3_1 <= r_stateReg2_0_2;
        r_stateReg2_0_2 <= r_stateReg2_1_2;
        r_stateReg2_1_2 <= r_stateReg2_2_2;
        r_stateReg2_2_2 <= r_stateReg2_3_2;
        r_stateReg2_3_2 <= r_stateReg2_0_3;
        r_stateReg2_0_3 <= r_stateReg2_1_3;
        r_stateReg2_1_3 <= r_stateReg2_2_3;
        r_stateReg2_2_3 <= r_stateReg2_3_3;
        r_stateReg2_3_3 <= r_sbox_io_sbOut1;
        if(r_finalKeyAdd) begin
          r_stateReg2_3_3 <= r_addroundkey2_io_b;
        end
      end else begin
        if(r_shiftRowsRotation) begin
          r_stateReg1_0_0 <= r_stateReg1_0_0;
          r_stateReg1_0_1 <= r_stateReg1_0_1;
          r_stateReg1_0_2 <= r_stateReg1_0_2;
          r_stateReg1_0_3 <= r_stateReg1_0_3;
          r_stateReg1_1_0 <= r_stateReg1_1_1;
          r_stateReg1_1_1 <= r_stateReg1_1_2;
          r_stateReg1_1_2 <= r_stateReg1_1_3;
          r_stateReg1_1_3 <= r_stateReg1_1_0;
          r_stateReg1_2_0 <= r_stateReg1_2_2;
          r_stateReg1_2_1 <= r_stateReg1_2_3;
          r_stateReg1_2_2 <= r_stateReg1_2_0;
          r_stateReg1_2_3 <= r_stateReg1_2_1;
          r_stateReg1_3_0 <= r_stateReg1_3_3;
          r_stateReg1_3_1 <= r_stateReg1_3_0;
          r_stateReg1_3_2 <= r_stateReg1_3_1;
          r_stateReg1_3_3 <= r_stateReg1_3_2;
          r_stateReg2_0_0 <= r_stateReg2_0_0;
          r_stateReg2_0_1 <= r_stateReg2_0_1;
          r_stateReg2_0_2 <= r_stateReg2_0_2;
          r_stateReg2_0_3 <= r_stateReg2_0_3;
          r_stateReg2_1_0 <= r_stateReg2_1_1;
          r_stateReg2_1_1 <= r_stateReg2_1_2;
          r_stateReg2_1_2 <= r_stateReg2_1_3;
          r_stateReg2_1_3 <= r_stateReg2_1_0;
          r_stateReg2_2_0 <= r_stateReg2_2_2;
          r_stateReg2_2_1 <= r_stateReg2_2_3;
          r_stateReg2_2_2 <= r_stateReg2_2_0;
          r_stateReg2_2_3 <= r_stateReg2_2_1;
          r_stateReg2_3_0 <= r_stateReg2_3_3;
          r_stateReg2_3_1 <= r_stateReg2_3_0;
          r_stateReg2_3_2 <= r_stateReg2_3_1;
          r_stateReg2_3_3 <= r_stateReg2_3_2;
        end else begin
          if(r_mixColumnsRotation) begin
            r_stateReg1_0_0 <= r_stateReg1_0_1;
            r_stateReg1_1_0 <= r_stateReg1_1_1;
            r_stateReg1_2_0 <= r_stateReg1_2_1;
            r_stateReg1_3_0 <= r_stateReg1_3_1;
            r_stateReg1_0_1 <= r_stateReg1_0_2;
            r_stateReg1_1_1 <= r_stateReg1_1_2;
            r_stateReg1_2_1 <= r_stateReg1_2_2;
            r_stateReg1_3_1 <= r_stateReg1_3_2;
            r_stateReg1_0_2 <= r_stateReg1_0_3;
            r_stateReg1_1_2 <= r_stateReg1_1_3;
            r_stateReg1_2_2 <= r_stateReg1_2_3;
            r_stateReg1_3_2 <= r_stateReg1_3_3;
            r_stateReg1_0_3 <= r_mixcolumns1_io_mcOut1;
            r_stateReg1_1_3 <= r_mixcolumns1_io_mcOut2;
            r_stateReg1_2_3 <= r_mixcolumns1_io_mcOut3;
            r_stateReg1_3_3 <= r_mixcolumns1_io_mcOut4;
            if(r_finalRound) begin
              r_stateReg1_0_3 <= r_stateReg1_0_0;
              r_stateReg1_1_3 <= r_stateReg1_1_0;
              r_stateReg1_2_3 <= r_stateReg1_2_0;
              r_stateReg1_3_3 <= r_stateReg1_3_0;
            end
            r_stateReg2_0_0 <= r_stateReg2_0_1;
            r_stateReg2_1_0 <= r_stateReg2_1_1;
            r_stateReg2_2_0 <= r_stateReg2_2_1;
            r_stateReg2_3_0 <= r_stateReg2_3_1;
            r_stateReg2_0_1 <= r_stateReg2_0_2;
            r_stateReg2_1_1 <= r_stateReg2_1_2;
            r_stateReg2_2_1 <= r_stateReg2_2_2;
            r_stateReg2_3_1 <= r_stateReg2_3_2;
            r_stateReg2_0_2 <= r_stateReg2_0_3;
            r_stateReg2_1_2 <= r_stateReg2_1_3;
            r_stateReg2_2_2 <= r_stateReg2_2_3;
            r_stateReg2_3_2 <= r_stateReg2_3_3;
            r_stateReg2_0_3 <= r_mixcolumns2_io_mcOut1;
            r_stateReg2_1_3 <= r_mixcolumns2_io_mcOut2;
            r_stateReg2_2_3 <= r_mixcolumns2_io_mcOut3;
            r_stateReg2_3_3 <= r_mixcolumns2_io_mcOut4;
            if(r_finalRound) begin
              r_stateReg2_0_3 <= r_stateReg2_0_0;
              r_stateReg2_1_3 <= r_stateReg2_1_0;
              r_stateReg2_2_3 <= r_stateReg2_2_0;
              r_stateReg2_3_3 <= r_stateReg2_3_0;
            end
          end
        end
      end
      if(r_keyRotation) begin
        r_keyReg1_0_0 <= r_keyReg1_1_0;
        r_keyReg1_1_0 <= r_keyReg1_2_0;
        r_keyReg1_2_0 <= r_keyReg1_3_0;
        r_keyReg1_0_1 <= r_keyReg1_1_1;
        r_keyReg1_1_1 <= r_keyReg1_2_1;
        r_keyReg1_2_1 <= r_keyReg1_3_1;
        r_keyReg1_0_2 <= r_keyReg1_1_2;
        r_keyReg1_1_2 <= r_keyReg1_2_2;
        r_keyReg1_2_2 <= r_keyReg1_3_2;
        r_keyReg1_0_3 <= r_keyReg1_1_3;
        r_keyReg1_1_3 <= r_keyReg1_2_3;
        r_keyReg1_2_3 <= r_keyReg1_3_3;
        r_keyReg1_3_0 <= r_keyReg1_0_1;
        r_keyReg1_3_1 <= r_keyReg1_0_2;
        r_keyReg1_3_2 <= r_keyReg1_0_3;
        r_keyReg1_3_3 <= r_keyReg1_0_0;
        r_keyReg2_0_0 <= r_keyReg2_1_0;
        r_keyReg2_1_0 <= r_keyReg2_2_0;
        r_keyReg2_2_0 <= r_keyReg2_3_0;
        r_keyReg2_0_1 <= r_keyReg2_1_1;
        r_keyReg2_1_1 <= r_keyReg2_2_1;
        r_keyReg2_2_1 <= r_keyReg2_3_1;
        r_keyReg2_0_2 <= r_keyReg2_1_2;
        r_keyReg2_1_2 <= r_keyReg2_2_2;
        r_keyReg2_2_2 <= r_keyReg2_3_2;
        r_keyReg2_0_3 <= r_keyReg2_1_3;
        r_keyReg2_1_3 <= r_keyReg2_2_3;
        r_keyReg2_2_3 <= r_keyReg2_3_3;
        r_keyReg2_3_0 <= r_keyReg2_0_1;
        r_keyReg2_3_1 <= r_keyReg2_0_2;
        r_keyReg2_3_2 <= r_keyReg2_0_3;
        r_keyReg2_3_3 <= r_keyReg2_0_0;
        if(r_keyRotation2) begin
          r_keyReg1_3_0 <= (r_keyReg1_0_0 ^ r_keyReg1_0_1);
          r_keyReg1_3_1 <= r_keyReg1_0_2;
          r_keyReg1_3_2 <= r_keyReg1_0_3;
          r_keyReg1_3_3 <= r_keyReg1_0_0;
          r_keyReg2_3_0 <= (r_keyReg2_0_0 ^ r_keyReg2_0_1);
          r_keyReg2_3_1 <= r_keyReg2_0_2;
          r_keyReg2_3_2 <= r_keyReg2_0_3;
          r_keyReg2_3_3 <= r_keyReg2_0_0;
        end
      end else begin
        if(r_keySboxRotation) begin
          r_keyReg1_1_3 <= r_keyReg1_2_3;
          r_keyReg1_2_3 <= r_keyReg1_3_3;
          r_keyReg1_3_3 <= r_keyReg1_0_3;
          r_keyReg1_0_3 <= r_keyReg1_1_3;
          r_keyReg2_1_3 <= r_keyReg2_2_3;
          r_keyReg2_2_3 <= r_keyReg2_3_3;
          r_keyReg2_3_3 <= r_keyReg2_0_3;
          r_keyReg2_0_3 <= r_keyReg2_1_3;
        end else begin
          if(r_keyRCRotation) begin
            r_keyReg1_0_0 <= r_keyReg1_1_0;
            r_keyReg1_1_0 <= r_keyReg1_2_0;
            r_keyReg1_2_0 <= r_keyReg1_3_0;
            r_keyReg1_3_0 <= ((r_sbox_io_sbOut0 ^ r_keyReg1_0_0) ^ r_rc);
            r_keyReg2_0_0 <= r_keyReg2_1_0;
            r_keyReg2_1_0 <= r_keyReg2_2_0;
            r_keyReg2_2_0 <= r_keyReg2_3_0;
            r_keyReg2_3_0 <= (r_sbox_io_sbOut1 ^ r_keyReg2_0_0);
          end
        end
      end
      case(r_fsmState)
        States2_sIdle : begin
          r_fsmState <= States2_sIdle;
          r_stateReg1_0_0 <= 8'h0;
          r_stateReg1_0_1 <= 8'h0;
          r_stateReg1_0_2 <= 8'h0;
          r_stateReg1_0_3 <= 8'h0;
          r_stateReg1_1_0 <= 8'h0;
          r_stateReg1_1_1 <= 8'h0;
          r_stateReg1_1_2 <= 8'h0;
          r_stateReg1_1_3 <= 8'h0;
          r_stateReg1_2_0 <= 8'h0;
          r_stateReg1_2_1 <= 8'h0;
          r_stateReg1_2_2 <= 8'h0;
          r_stateReg1_2_3 <= 8'h0;
          r_stateReg1_3_0 <= 8'h0;
          r_stateReg1_3_1 <= 8'h0;
          r_stateReg1_3_2 <= 8'h0;
          r_stateReg1_3_3 <= 8'h0;
          r_stateReg2_0_0 <= 8'h0;
          r_stateReg2_0_1 <= 8'h0;
          r_stateReg2_0_2 <= 8'h0;
          r_stateReg2_0_3 <= 8'h0;
          r_stateReg2_1_0 <= 8'h0;
          r_stateReg2_1_1 <= 8'h0;
          r_stateReg2_1_2 <= 8'h0;
          r_stateReg2_1_3 <= 8'h0;
          r_stateReg2_2_0 <= 8'h0;
          r_stateReg2_2_1 <= 8'h0;
          r_stateReg2_2_2 <= 8'h0;
          r_stateReg2_2_3 <= 8'h0;
          r_stateReg2_3_0 <= 8'h0;
          r_stateReg2_3_1 <= 8'h0;
          r_stateReg2_3_2 <= 8'h0;
          r_stateReg2_3_3 <= 8'h0;
          r_keyReg1_0_0 <= 8'h0;
          r_keyReg1_0_1 <= 8'h0;
          r_keyReg1_0_2 <= 8'h0;
          r_keyReg1_0_3 <= 8'h0;
          r_keyReg1_1_0 <= 8'h0;
          r_keyReg1_1_1 <= 8'h0;
          r_keyReg1_1_2 <= 8'h0;
          r_keyReg1_1_3 <= 8'h0;
          r_keyReg1_2_0 <= 8'h0;
          r_keyReg1_2_1 <= 8'h0;
          r_keyReg1_2_2 <= 8'h0;
          r_keyReg1_2_3 <= 8'h0;
          r_keyReg1_3_0 <= 8'h0;
          r_keyReg1_3_1 <= 8'h0;
          r_keyReg1_3_2 <= 8'h0;
          r_keyReg1_3_3 <= 8'h0;
          r_keyReg2_0_0 <= 8'h0;
          r_keyReg2_0_1 <= 8'h0;
          r_keyReg2_0_2 <= 8'h0;
          r_keyReg2_0_3 <= 8'h0;
          r_keyReg2_1_0 <= 8'h0;
          r_keyReg2_1_1 <= 8'h0;
          r_keyReg2_1_2 <= 8'h0;
          r_keyReg2_1_3 <= 8'h0;
          r_keyReg2_2_0 <= 8'h0;
          r_keyReg2_2_1 <= 8'h0;
          r_keyReg2_2_2 <= 8'h0;
          r_keyReg2_2_3 <= 8'h0;
          r_keyReg2_3_0 <= 8'h0;
          r_keyReg2_3_1 <= 8'h0;
          r_keyReg2_3_2 <= 8'h0;
          r_keyReg2_3_3 <= 8'h0;
          r_roundConstant <= 8'h01;
          if(io_enable) begin
            r_fsmState <= States2_sInit;
          end
        end
        States2_sInit : begin
          r_fsmState <= States2_sInit;
          if(when_AES_Masked_l348) begin
            if(_zz_1[0]) begin
              r_stateReg1_0_0 <= _zz_r_stateReg1_0_0;
            end
            if(_zz_1[1]) begin
              r_stateReg1_0_1 <= _zz_r_stateReg1_0_0;
            end
            if(_zz_1[2]) begin
              r_stateReg1_0_2 <= _zz_r_stateReg1_0_0;
            end
            if(_zz_1[3]) begin
              r_stateReg1_0_3 <= _zz_r_stateReg1_0_0;
            end
            if(_zz_2[0]) begin
              r_stateReg1_1_0 <= _zz_r_stateReg1_1_0;
            end
            if(_zz_2[1]) begin
              r_stateReg1_1_1 <= _zz_r_stateReg1_1_0;
            end
            if(_zz_2[2]) begin
              r_stateReg1_1_2 <= _zz_r_stateReg1_1_0;
            end
            if(_zz_2[3]) begin
              r_stateReg1_1_3 <= _zz_r_stateReg1_1_0;
            end
            if(_zz_3[0]) begin
              r_stateReg1_2_0 <= _zz_r_stateReg1_2_0;
            end
            if(_zz_3[1]) begin
              r_stateReg1_2_1 <= _zz_r_stateReg1_2_0;
            end
            if(_zz_3[2]) begin
              r_stateReg1_2_2 <= _zz_r_stateReg1_2_0;
            end
            if(_zz_3[3]) begin
              r_stateReg1_2_3 <= _zz_r_stateReg1_2_0;
            end
            if(_zz_4[0]) begin
              r_stateReg1_3_0 <= _zz_r_stateReg1_3_0;
            end
            if(_zz_4[1]) begin
              r_stateReg1_3_1 <= _zz_r_stateReg1_3_0;
            end
            if(_zz_4[2]) begin
              r_stateReg1_3_2 <= _zz_r_stateReg1_3_0;
            end
            if(_zz_4[3]) begin
              r_stateReg1_3_3 <= _zz_r_stateReg1_3_0;
            end
            if(_zz_5[0]) begin
              r_keyReg1_0_0 <= _zz_r_keyReg1_0_0;
            end
            if(_zz_5[1]) begin
              r_keyReg1_0_1 <= _zz_r_keyReg1_0_0;
            end
            if(_zz_5[2]) begin
              r_keyReg1_0_2 <= _zz_r_keyReg1_0_0;
            end
            if(_zz_5[3]) begin
              r_keyReg1_0_3 <= _zz_r_keyReg1_0_0;
            end
            if(_zz_6[0]) begin
              r_keyReg1_1_0 <= _zz_r_keyReg1_1_0;
            end
            if(_zz_6[1]) begin
              r_keyReg1_1_1 <= _zz_r_keyReg1_1_0;
            end
            if(_zz_6[2]) begin
              r_keyReg1_1_2 <= _zz_r_keyReg1_1_0;
            end
            if(_zz_6[3]) begin
              r_keyReg1_1_3 <= _zz_r_keyReg1_1_0;
            end
            if(_zz_7[0]) begin
              r_keyReg1_2_0 <= _zz_r_keyReg1_2_0;
            end
            if(_zz_7[1]) begin
              r_keyReg1_2_1 <= _zz_r_keyReg1_2_0;
            end
            if(_zz_7[2]) begin
              r_keyReg1_2_2 <= _zz_r_keyReg1_2_0;
            end
            if(_zz_7[3]) begin
              r_keyReg1_2_3 <= _zz_r_keyReg1_2_0;
            end
            if(_zz_8[0]) begin
              r_keyReg1_3_0 <= _zz_r_keyReg1_3_0;
            end
            if(_zz_8[1]) begin
              r_keyReg1_3_1 <= _zz_r_keyReg1_3_0;
            end
            if(_zz_8[2]) begin
              r_keyReg1_3_2 <= _zz_r_keyReg1_3_0;
            end
            if(_zz_8[3]) begin
              r_keyReg1_3_3 <= _zz_r_keyReg1_3_0;
            end
          end
          if(when_AES_Masked_l359) begin
            if(_zz_9[0]) begin
              r_keyReg2_0_0 <= _zz_r_keyReg2_0_0;
            end
            if(_zz_9[1]) begin
              r_keyReg2_0_1 <= _zz_r_keyReg2_0_0;
            end
            if(_zz_9[2]) begin
              r_keyReg2_0_2 <= _zz_r_keyReg2_0_0;
            end
            if(_zz_9[3]) begin
              r_keyReg2_0_3 <= _zz_r_keyReg2_0_0;
            end
            if(_zz_10[0]) begin
              r_keyReg2_1_0 <= _zz_r_keyReg2_1_0;
            end
            if(_zz_10[1]) begin
              r_keyReg2_1_1 <= _zz_r_keyReg2_1_0;
            end
            if(_zz_10[2]) begin
              r_keyReg2_1_2 <= _zz_r_keyReg2_1_0;
            end
            if(_zz_10[3]) begin
              r_keyReg2_1_3 <= _zz_r_keyReg2_1_0;
            end
            if(_zz_11[0]) begin
              r_keyReg2_2_0 <= _zz_r_keyReg2_2_0;
            end
            if(_zz_11[1]) begin
              r_keyReg2_2_1 <= _zz_r_keyReg2_2_0;
            end
            if(_zz_11[2]) begin
              r_keyReg2_2_2 <= _zz_r_keyReg2_2_0;
            end
            if(_zz_11[3]) begin
              r_keyReg2_2_3 <= _zz_r_keyReg2_2_0;
            end
            if(_zz_12[0]) begin
              r_keyReg2_3_0 <= _zz_r_keyReg2_3_0;
            end
            if(_zz_12[1]) begin
              r_keyReg2_3_1 <= _zz_r_keyReg2_3_0;
            end
            if(_zz_12[2]) begin
              r_keyReg2_3_2 <= _zz_r_keyReg2_3_0;
            end
            if(_zz_12[3]) begin
              r_keyReg2_3_3 <= _zz_r_keyReg2_3_0;
            end
            if(_zz_13[0]) begin
              r_stateReg2_0_0 <= _zz_r_stateReg2_0_0;
            end
            if(_zz_13[1]) begin
              r_stateReg2_0_1 <= _zz_r_stateReg2_0_0;
            end
            if(_zz_13[2]) begin
              r_stateReg2_0_2 <= _zz_r_stateReg2_0_0;
            end
            if(_zz_13[3]) begin
              r_stateReg2_0_3 <= _zz_r_stateReg2_0_0;
            end
            if(_zz_14[0]) begin
              r_stateReg2_1_0 <= _zz_r_stateReg2_1_0;
            end
            if(_zz_14[1]) begin
              r_stateReg2_1_1 <= _zz_r_stateReg2_1_0;
            end
            if(_zz_14[2]) begin
              r_stateReg2_1_2 <= _zz_r_stateReg2_1_0;
            end
            if(_zz_14[3]) begin
              r_stateReg2_1_3 <= _zz_r_stateReg2_1_0;
            end
            if(_zz_15[0]) begin
              r_stateReg2_2_0 <= _zz_r_stateReg2_2_0;
            end
            if(_zz_15[1]) begin
              r_stateReg2_2_1 <= _zz_r_stateReg2_2_0;
            end
            if(_zz_15[2]) begin
              r_stateReg2_2_2 <= _zz_r_stateReg2_2_0;
            end
            if(_zz_15[3]) begin
              r_stateReg2_2_3 <= _zz_r_stateReg2_2_0;
            end
            if(_zz_16[0]) begin
              r_stateReg2_3_0 <= _zz_r_stateReg2_3_0;
            end
            if(_zz_16[1]) begin
              r_stateReg2_3_1 <= _zz_r_stateReg2_3_0;
            end
            if(_zz_16[2]) begin
              r_stateReg2_3_2 <= _zz_r_stateReg2_3_0;
            end
            if(_zz_16[3]) begin
              r_stateReg2_3_3 <= _zz_r_stateReg2_3_0;
            end
          end
          if(when_AES_Masked_l372) begin
            r_fsmState <= States2_sRound;
          end
        end
        States2_sRound : begin
          r_fsmState <= States2_sRound;
          if(when_AES_Masked_l381) begin
            if(when_AES_Masked_l383) begin
              r_fsmState <= States2_sDone;
            end
          end
        end
        default : begin
          r_fsmState <= States2_sDone;
          if(when_AES_Masked_l433) begin
            r_fsmState <= States2_sIdle;
          end
        end
      endcase
    end
  end


endmodule
