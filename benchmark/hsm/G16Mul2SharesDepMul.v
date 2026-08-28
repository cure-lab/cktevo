module G16Mul2SharesDepMul (
  input               io_clk,
  input               io_reset,
  input      [3:0]    io_x_0,
  input      [3:0]    io_x_1,
  input      [3:0]    io_y_0,
  input      [3:0]    io_y_1,
  input      [7:0]    io_m,
  output     [3:0]    io_z_0,
  output     [3:0]    io_z_1,
  input               io_clk_1,
  input               io_reset_1
);

  wire       [3:0]    g16Mul_18_io_b;
  wire       [3:0]    g16Mul_19_io_b;
  wire       [3:0]    g16Mul_14_io_x;
  wire       [3:0]    g16Mul_15_io_x;
  wire       [3:0]    g16Mul_16_io_x;
  wire       [3:0]    g16Mul_17_io_x;
  wire       [3:0]    g16Mul_18_io_x;
  wire       [3:0]    g16Mul_19_io_x;
  reg        [3:0]    _zz_io_b;
  reg        [3:0]    _zz_io_b_1;
  reg        [3:0]    _zz_io_z_0;
  reg        [3:0]    _zz_io_z_1;
  reg        [3:0]    _zz_io_a;
  reg        [3:0]    _zz_io_a_1;
  reg        [3:0]    _zz_io_b_2;
  reg        [3:0]    _zz_io_b_3;

  G16Mul g16Mul_14 (
    .io_a    (_zz_io_a[3:0]        ), //i
    .io_b    (_zz_io_b[3:0]        ), //i
    .io_x    (g16Mul_14_io_x[3:0]  )  //o
  );
  G16Mul g16Mul_15 (
    .io_a    (_zz_io_a_1[3:0]      ), //i
    .io_b    (_zz_io_b_1[3:0]      ), //i
    .io_x    (g16Mul_15_io_x[3:0]  )  //o
  );
  G16Mul g16Mul_16 (
    .io_a    (_zz_io_a[3:0]        ), //i
    .io_b    (_zz_io_b_2[3:0]      ), //i
    .io_x    (g16Mul_16_io_x[3:0]  )  //o
  );
  G16Mul g16Mul_17 (
    .io_a    (_zz_io_a_1[3:0]      ), //i
    .io_b    (_zz_io_b_3[3:0]      ), //i
    .io_x    (g16Mul_17_io_x[3:0]  )  //o
  );
  G16Mul g16Mul_18 (
    .io_a    (io_x_0[3:0]          ), //i
    .io_b    (g16Mul_18_io_b[3:0]  ), //i
    .io_x    (g16Mul_18_io_x[3:0]  )  //o
  );
  G16Mul g16Mul_19 (
    .io_a    (io_x_1[3:0]          ), //i
    .io_b    (g16Mul_19_io_b[3:0]  ), //i
    .io_x    (g16Mul_19_io_x[3:0]  )  //o
  );
  assign io_z_0 = ((g16Mul_16_io_x ^ g16Mul_14_io_x) ^ _zz_io_z_0);
  assign io_z_1 = ((g16Mul_17_io_x ^ g16Mul_15_io_x) ^ _zz_io_z_1);
  assign g16Mul_18_io_b = io_m[7 : 4];
  assign g16Mul_19_io_b = io_m[7 : 4];
  always @(posedge io_clk_1 or posedge io_reset_1) begin
    if(io_reset_1) begin
      _zz_io_b <= 4'b0000;
      _zz_io_b_1 <= 4'b0000;
      _zz_io_z_0 <= 4'b0000;
      _zz_io_z_1 <= 4'b0000;
      _zz_io_a <= 4'b0000;
      _zz_io_a_1 <= 4'b0000;
      _zz_io_b_2 <= 4'b0000;
      _zz_io_b_3 <= 4'b0000;
    end else begin
      _zz_io_a <= io_x_0;
      _zz_io_a_1 <= io_x_1;
      _zz_io_b_2 <= io_y_0;
      _zz_io_b_3 <= io_y_1;
      _zz_io_b <= (io_y_1 ^ io_m[7 : 4]);
      _zz_io_b_1 <= (io_y_0 ^ io_m[7 : 4]);
      _zz_io_z_0 <= (g16Mul_18_io_x ^ io_m[3 : 0]);
      _zz_io_z_1 <= (g16Mul_19_io_x ^ io_m[3 : 0]);
    end
  end


endmodule
