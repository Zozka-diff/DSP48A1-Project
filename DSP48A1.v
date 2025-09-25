module DSP48A1 (A,B,BCIN,D,C,CARRYIN,M,P,CARRYOUT,CARRTOUTF,clk,OPMODE,CEA,CEB,CEC,CECARRYIN,CED,CEM,CEP,CEOPMODE,
RSTA,RSTB,RSTC,RSTCARRYIN,RSTD,RSTM,RSTOPMODE,RSTP,BCOUT,PCIN,PCOUT);
parameter A0REG = 0; parameter A1REG = 1;
parameter B0REG = 0; parameter B1REG = 1;
parameter CREG = 1; parameter DREG = 1; parameter MREG = 1; parameter PREG = 1; parameter CARRYINREG = 1;
parameter CARRYOUTREG = 1; parameter OPMODEREG = 1; parameter CARRYINSEL = "OPMODE5";
parameter B_INPUT = "DIRECT"; parameter RSTTYPE = "SYNC";
input [17:0] A,B,BCIN,D;
input [47:0] C,PCIN;
wire [17:0] A0_reg,A1_reg,B0_reg,B1_reg,D_reg; reg CYI,CYO; wire [17:0] B0_in;
wire [47:0] C_reg;
input [7:0] OPMODE; wire [7:0] OPMODE_reg;
input CEA,CEB,CEC,CECARRYIN,CED,CEM,CEOPMODE,CEP,RSTA,RSTB,RSTC,RSTCARRYIN,RSTD,RSTM,RSTOPMODE,RSTP,clk,CARRYIN;
output [47:0] P,PCOUT;
output [35:0] M; wire [35:0] M_reg;
output [17:0] BCOUT;
output CARRYOUT, CARRTOUTF;
reg [47:0] mul_out;
reg [17:0] pre_add_sub,pre_sel;
reg [47:0] post_add_sub;
wire [47:0] muxz,muxx;
wire carryin,CIN;
reg carryout;

mux x ({D_reg,A1_reg,B1_reg},P,M_reg,muxx,OPMODE_reg[1:0]);
mux z (C_reg,P,PCIN,muxz,OPMODE_reg[3:2]);

assign CARRTOUTF = CARRYOUT;
assign M = M_reg;
assign BCOUT = B1_reg;
assign PCOUT = P;

generate
    if (RSTTYPE == "SYNC") begin
      reg_mux_sync #(.sel(A0REG)) a0 (A,CEA,clk,A0_reg,RSTA);
      reg_mux_sync #(.sel(A1REG)) a1 (A0_reg,CEA,clk,A1_reg,RSTA);
      in_mux #(.sel(B_INPUT)) b_in (B,BCIN,B0_in);
      in_mux #(.sel(CARRYINSEL),.width(1)) cin (OPMODE_reg[5],CARRYIN,carryin);
      reg_mux_sync #(.sel(CARRYINREG),.width(1)) cyi (carryin,CECARRYIN,clk,CIN,RSTCARRYIN);
      reg_mux_sync #(.sel(CARRYINREG),.width(1)) cyo (carryout,CECARRYIN,clk,CARRYOUT,RSTCARRYIN);
      reg_mux_sync #(.sel(B0REG)) b0 (B0_in,CEB,clk,B0_reg,RSTB);
      reg_mux_sync #(.sel(B1REG)) b1 (pre_sel,CEB,clk,B1_reg,RSTB);
      reg_mux_sync #(.sel(CREG),.width(48)) c (C,CEC,clk,C_reg,RSTC);
      reg_mux_sync #(.sel(DREG)) d (D,CED,clk,D_reg,RSTD);
      reg_mux_sync #(.sel(MREG),.width(36)) mreg (mul_out,CEM,clk,M_reg,RSTM);
      reg_mux_sync #(.sel(PREG),.width(48)) p (post_add_sub,CEP,clk,P,RSTP);
      reg_mux_sync #(.sel(OPMODEREG),.width(8)) opmodereg (OPMODE,CEOPMODE,clk,OPMODE_reg,RSTOPMODE);

      always @(*) begin
       if (OPMODE_reg[6])
       pre_add_sub = D_reg - B0_reg;
       else 
       pre_add_sub = D_reg + B0_reg;

       case (OPMODE_reg[4])
       0 : pre_sel = B0_reg;
       1 : pre_sel = pre_add_sub;
       endcase  
      mul_out = B1_reg * A1_reg;
      if (OPMODE_reg[7])
      post_add_sub = muxz - (muxx + CIN);
      else 
      {carryout,post_add_sub} = muxz + muxx + CIN;
      end 
    end
    else if (RSTTYPE == "ASYNC") begin
      reg_mux_Async #(.sel(A0REG)) a0 (A,CEA,clk,A0_reg,RSTA);
      reg_mux_Async #(.sel(A1REG)) a1 (A0_reg,CEA,clk,A1_reg,RSTA);
      in_mux #(.sel(B_INPUT)) b_in (B,BCIN,B0_in);
      in_mux #(.sel(CARRYINSEL),.width(1)) cin (OPMODE_reg[5],CARRYIN,carryin);
      reg_mux_Async #(.sel(CARRYINREG),.width(1)) cyi (carryin,CECARRYIN,clk,CIN,RSTCARRYIN);
      reg_mux_Async #(.sel(CARRYINREG),.width(1)) cyo (carryout,CECARRYIN,clk,CARRYOUT,RSTCARRYIN);
      reg_mux_Async #(.sel(B0REG)) b0 (B0_in,CEB,clk,B0_reg,RSTB);
      reg_mux_Async #(.sel(B1REG)) b1 (pre_sel,CEB,clk,B1_reg,RSTB);
      reg_mux_Async #(.sel(CREG),.width(48)) c (C,CEC,clk,C_reg,RSTC);
      reg_mux_Async #(.sel(DREG)) d (D,CED,clk,D_reg,RSTD);
      reg_mux_Async #(.sel(MREG),.width(36)) m (mul_out,CEM,clk,M_reg,RSTM);
      reg_mux_Async #(.sel(PREG),.width(48)) p (post_add_sub,CEP,clk,P,RSTP);
      reg_mux_Async #(.sel(OPMODEREG),.width(8)) opmodereg (OPMODE,CEOPMODE,clk,OPMODE_reg,RSTOPMODE);

      always @(*) begin
       if (OPMODE_reg[6])
       pre_add_sub = D_reg - B0_reg;
       else 
       pre_add_sub = D_reg + B0_reg;

       case (OPMODE_reg[4])
       0 : pre_sel = B0_reg;
       1 : pre_sel = pre_add_sub;
       endcase  
      mul_out = B1_reg * A1_reg;
      if (OPMODE_reg[7])
      post_add_sub = muxz - (muxx + CIN);
      else
      {carryout,post_add_sub} = muxz + muxx + CIN;

      end
    end
endgenerate    
endmodule