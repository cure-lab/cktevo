module G16Inv2SharesDep (
  input               io_clk,
  input               io_reset,
  input      [3:0]    io_x_0,
  input      [3:0]    io_x_1,
  input      [11:0]   io_m,
  output     [3:0]    io_z_0,
  output     [3:0]    io_z_1,
  input               io_clk_1,
  input               io_reset_1
);

  wire       [3:0]    g4Mul2SharesDepMul_3_io_m;
  wire       [3:0]    g4Mul2SharesDepMul_4_io_m;
  wire       [3:0]    g4Mul2SharesDepMul_5_io_m;
  wire       [1:0]    g4Sq_8_io_t;
  wire       [1:0]    g4Sq_9_io_t;
  wire       [1:0]    g4Sq_10_io_t;
  wire       [1:0]    g4Sq_11_io_t;
  wire       [1:0]    g4Mul2SharesDepMul_3_io_z_0;
  wire       [1:0]    g4Mul2SharesDepMul_3_io_z_1;
  wire       [1:0]    g4Mul2SharesDepMul_4_io_z_0;
  wire       [1:0]    g4Mul2SharesDepMul_4_io_z_1;
  wire       [1:0]    g4Mul2SharesDepMul_5_io_z_0;
  wire       [1:0]    g4Mul2SharesDepMul_5_io_z_1;
  wire       [1:0]    g4Sq_8_io_x;
  wire       [1:0]    g4ScaleN_16_io_x;
  wire       [1:0]    g4Sq_9_io_x;
  wire       [1:0]    g4Sq_10_io_x;
  wire       [1:0]    g4ScaleN_17_io_x;
  wire       [1:0]    g4Sq_11_io_x;
  wire       [1:0]    _zz_io_x_0;
  wire       [1:0]    _zz_io_x_1;
  wire       [1:0]    _zz_io_y_0;
  wire       [1:0]    _zz_io_y_1;
  wire       [1:0]    _zz_io_y_0_1;
  wire       [1:0]    _zz_io_y_1_1;
  reg        [1:0]    _zz_io_t;
  reg        [1:0]    _zz_io_t_1;
  reg        [1:0]    _zz_io_x_0_1;
  reg        [1:0]    _zz_io_x_1_1;
  reg        [1:0]    _zz_io_x_0_2;
  reg        [1:0]    _zz_io_x_1_2;

  G4Mul2SharesDepMul g4Mul2SharesDepMul_3 (
    .io_clk        (io_clk                            ), //i
    .io_reset      (io_reset                          ), //i
    .io_x_0        (_zz_io_x_0[1:0]                   ), //i
    .io_x_1        (_zz_io_x_1[1:0]                   ), //i
    .io_y_0        (_zz_io_y_0[1:0]                   ), //i
    .io_y_1        (_zz_io_y_1[1:0]                   ), //i
    .io_m          (g4Mul2SharesDepMul_3_io_m[3:0]    ), //i
    .io_z_0        (g4Mul2SharesDepMul_3_io_z_0[1:0]  ), //o
    .io_z_1        (g4Mul2SharesDepMul_3_io_z_1[1:0]  ), //o
    .io_clk_1      (io_clk_1                          ), //i
    .io_reset_1    (io_reset_1                        )  //i
  );
  G4Mul2SharesDepMul g4Mul2SharesDepMul_4 (
    .io_clk        (io_clk                            ), //i
    .io_reset      (io_reset                          ), //i
    .io_x_0        (_zz_io_x_0_2[1:0]                 ), //i
    .io_x_1        (_zz_io_x_1_2[1:0]                 ), //i
    .io_y_0        (_zz_io_y_0_1[1:0]                 ), //i
    .io_y_1        (_zz_io_y_1_1[1:0]                 ), //i
    .io_m          (g4Mul2SharesDepMul_4_io_m[3:0]    ), //i
    .io_z_0        (g4Mul2SharesDepMul_4_io_z_0[1:0]  ), //o
    .io_z_1        (g4Mul2SharesDepMul_4_io_z_1[1:0]  ), //o
    .io_clk_1      (io_clk_1                          ), //i
    .io_reset_1    (io_reset_1                        )  //i
  );
  G4Mul2SharesDepMul g4Mul2SharesDepMul_5 (
    .io_clk        (io_clk                            ), //i
    .io_reset      (io_reset                          ), //i
    .io_x_0        (_zz_io_x_0_1[1:0]                 ), //i
    .io_x_1        (_zz_io_x_1_1[1:0]                 ), //i
    .io_y_0        (_zz_io_y_0_1[1:0]                 ), //i
    .io_y_1        (_zz_io_y_1_1[1:0]                 ), //i
    .io_m          (g4Mul2SharesDepMul_5_io_m[3:0]    ), //i
    .io_z_0        (g4Mul2SharesDepMul_5_io_z_0[1:0]  ), //o
    .io_z_1        (g4Mul2SharesDepMul_5_io_z_1[1:0]  ), //o
    .io_clk_1      (io_clk_1                          ), //i
    .io_reset_1    (io_reset_1                        )  //i
  );
  G4Sq g4Sq_8 (
    .io_t    (g4Sq_8_io_t[1:0]  ), //i
    .io_x    (g4Sq_8_io_x[1:0]  )  //o
  );
  G4ScaleN g4ScaleN_16 (
    .io_t    (g4Sq_8_io_x[1:0]       ), //i
    .io_x    (g4ScaleN_16_io_x[1:0]  )  //o
  );
  G4Sq g4Sq_9 (
    .io_t    (g4Sq_9_io_t[1:0]  ), //i
    .io_x    (g4Sq_9_io_x[1:0]  )  //o
  );
  G4Sq g4Sq_10 (
    .io_t    (g4Sq_10_io_t[1:0]  ), //i
    .io_x    (g4Sq_10_io_x[1:0]  )  //o
  );
  G4ScaleN g4ScaleN_17 (
    .io_t    (g4Sq_10_io_x[1:0]      ), //i
    .io_x    (g4ScaleN_17_io_x[1:0]  )  //o
  );
  G4Sq g4Sq_11 (
    .io_t    (g4Sq_11_io_t[1:0]  ), //i
    .io_x    (g4Sq_11_io_x[1:0]  )  //o
  );
  assign _zz_io_x_0 = io_x_0[3 : 2];
  assign _zz_io_y_0 = io_x_0[1 : 0];
  assign g4Sq_8_io_t = (_zz_io_x_0 ^ _zz_io_y_0);
  assign g4Sq_9_io_t = (_zz_io_t ^ g4Mul2SharesDepMul_3_io_z_0);
  assign _zz_io_y_0_1 = g4Sq_9_io_x;
  assign _zz_io_x_1 = io_x_1[3 : 2];
  assign _zz_io_y_1 = io_x_1[1 : 0];
  assign g4Sq_10_io_t = (_zz_io_x_1 ^ _zz_io_y_1);
  assign g4Sq_11_io_t = (_zz_io_t_1 ^ g4Mul2SharesDepMul_3_io_z_1);
  assign _zz_io_y_1_1 = g4Sq_11_io_x;
  assign g4Mul2SharesDepMul_3_io_m = io_m[11 : 8];
  assign g4Mul2SharesDepMul_4_io_m = io_m[7 : 4];
  assign g4Mul2SharesDepMul_5_io_m = io_m[3 : 0];
  assign io_z_0 = {g4Mul2SharesDepMul_4_io_z_0,g4Mul2SharesDepMul_5_io_z_0};
  assign io_z_1 = {g4Mul2SharesDepMul_4_io_z_1,g4Mul2SharesDepMul_5_io_z_1};
  always @(posedge io_clk_1 or posedge io_reset_1) begin
    if(io_reset_1) begin
      _zz_io_t <= 2'b00;
      _zz_io_t_1 <= 2'b00;
      _zz_io_x_0_1 <= 2'b00;
      _zz_io_x_1_1 <= 2'b00;
      _zz_io_x_0_2 <= 2'b00;
      _zz_io_x_1_2 <= 2'b00;
    end else begin
      _zz_io_x_0_1 <= _zz_io_x_0;
      _zz_io_x_0_2 <= _zz_io_y_0;
      _zz_io_t <= g4ScaleN_16_io_x;
      _zz_io_x_1_1 <= _zz_io_x_1;
      _zz_io_x_1_2 <= _zz_io_y_1;
      _zz_io_t_1 <= g4ScaleN_17_io_x;
    end
  end


endmodule
