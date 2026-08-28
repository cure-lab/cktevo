module G4Mul2SharesDepMul (
  input               io_clk,
  input               io_reset,
  input      [1:0]    io_x_0,
  input      [1:0]    io_x_1,
  input      [1:0]    io_y_0,
  input      [1:0]    io_y_1,
  input      [3:0]    io_m,
  output     [1:0]    io_z_0,
  output     [1:0]    io_z_1,
  input               io_clk_1,
  input               io_reset_1
);

  wire       [1:0]    g4Mul_64_io_b;
  wire       [1:0]    g4Mul_65_io_b;
  wire       [1:0]    g4Mul_60_io_x;
  wire       [1:0]    g4Mul_61_io_x;
  wire       [1:0]    g4Mul_62_io_x;
  wire       [1:0]    g4Mul_63_io_x;
  wire       [1:0]    g4Mul_64_io_x;
  wire       [1:0]    g4Mul_65_io_x;
  reg        [1:0]    _zz_io_b;
  reg        [1:0]    _zz_io_b_1;
  reg        [1:0]    _zz_io_z_0;
  reg        [1:0]    _zz_io_z_1;
  reg        [1:0]    _zz_io_a;
  reg        [1:0]    _zz_io_a_1;
  reg        [1:0]    _zz_io_b_2;
  reg        [1:0]    _zz_io_b_3;

  G4Mul g4Mul_60 (
    .io_a    (_zz_io_a[1:0]       ), //i
    .io_b    (_zz_io_b[1:0]       ), //i
    .io_x    (g4Mul_60_io_x[1:0]  )  //o
  );
  G4Mul g4Mul_61 (
    .io_a    (_zz_io_a_1[1:0]     ), //i
    .io_b    (_zz_io_b_1[1:0]     ), //i
    .io_x    (g4Mul_61_io_x[1:0]  )  //o
  );
  G4Mul g4Mul_62 (
    .io_a    (_zz_io_a[1:0]       ), //i
    .io_b    (_zz_io_b_2[1:0]     ), //i
    .io_x    (g4Mul_62_io_x[1:0]  )  //o
  );
  G4Mul g4Mul_63 (
    .io_a    (_zz_io_a_1[1:0]     ), //i
    .io_b    (_zz_io_b_3[1:0]     ), //i
    .io_x    (g4Mul_63_io_x[1:0]  )  //o
  );
  G4Mul g4Mul_64 (
    .io_a    (io_x_0[1:0]         ), //i
    .io_b    (g4Mul_64_io_b[1:0]  ), //i
    .io_x    (g4Mul_64_io_x[1:0]  )  //o
  );
  G4Mul g4Mul_65 (
    .io_a    (io_x_1[1:0]         ), //i
    .io_b    (g4Mul_65_io_b[1:0]  ), //i
    .io_x    (g4Mul_65_io_x[1:0]  )  //o
  );
  assign io_z_0 = ((g4Mul_62_io_x ^ g4Mul_60_io_x) ^ _zz_io_z_0);
  assign io_z_1 = ((g4Mul_63_io_x ^ g4Mul_61_io_x) ^ _zz_io_z_1);
  assign g4Mul_64_io_b = io_m[3 : 2];
  assign g4Mul_65_io_b = io_m[3 : 2];
  always @(posedge io_clk_1 or posedge io_reset_1) begin
    if(io_reset_1) begin
      _zz_io_b <= 2'b00;
      _zz_io_b_1 <= 2'b00;
      _zz_io_z_0 <= 2'b00;
      _zz_io_z_1 <= 2'b00;
      _zz_io_a <= 2'b00;
      _zz_io_a_1 <= 2'b00;
      _zz_io_b_2 <= 2'b00;
      _zz_io_b_3 <= 2'b00;
    end else begin
      _zz_io_a <= io_x_0;
      _zz_io_a_1 <= io_x_1;
      _zz_io_b_2 <= io_y_0;
      _zz_io_b_3 <= io_y_1;
      _zz_io_b <= (io_y_1 ^ io_m[3 : 2]);
      _zz_io_b_1 <= (io_y_0 ^ io_m[3 : 2]);
      _zz_io_z_0 <= (g4Mul_64_io_x ^ io_m[1 : 0]);
      _zz_io_z_1 <= (g4Mul_65_io_x ^ io_m[1 : 0]);
    end
  end


endmodule
