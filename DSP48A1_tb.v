module DSP48A1_tb ();
reg [17:0] A,B,BCIN,D;
reg [47:0] C,PCIN;
reg [7:0] OPMODE;
reg CEA,CEB,CEC,CECARRYIN,CED,CEM,CEP,CEOPMODE,RSTA,RSTB,RSTC,RSTCARRYIN,RSTD,RSTM,RSTOPMODE,RSTP,clk,CARRYIN;
wire [47:0] P,PCOUT;
reg [47:0] P_EXC;
wire [35:0] M;
wire [17:0] BCOUT;
wire CARRYOUT, CARRTOUTF;

DSP48A1 dut (A,B,BCIN,D,C,CARRYIN,M,P,CARRYOUT,CARRTOUTF,clk,OPMODE,CEA,CEB,CEC,CECARRYIN,CED,CEM,CEP,CEOPMODE,
RSTA,RSTB,RSTC,RSTCARRYIN,RSTD,RSTM,RSTOPMODE,RSTP,BCOUT,PCIN,PCOUT);

initial begin
clk = 0;
forever
#1 clk = ~clk;
end

initial begin
CARRYIN = 1; CEA = 1; CEB = 1; CEC = 1; CECARRYIN = 1; CED = 1; CEM = 1; CEOPMODE = 1; CEP = 1;
RSTP = 1; P_EXC = 0; OPMODE = 8'b00000000; RSTA = 1; RSTB = 1; RSTC = 1; RSTCARRYIN = 1; RSTD = 1; RSTM = 1; RSTOPMODE = 1;
@(negedge clk)
RSTP = 0; A = 8; B = 9; C = 12; D = 17; OPMODE = 8'b00111110; P_EXC = 12; RSTA = 0; RSTB = 0; RSTC = 0; RSTCARRYIN = 0; RSTD = 0; RSTM = 0; RSTOPMODE = 0;
@(negedge clk)
A = 50; B = 60; C = 70; D = 80; OPMODE = 8'b00010011; P_EXC = {D[11:0],A,B}+OPMODE[5];
@(negedge clk)
A = 15; B = 8; C = 2; D = 170; OPMODE = 8'b00111100; P_EXC = C + 0;
@(negedge clk)
P_EXC = C + 1;
$stop;
end
endmodule