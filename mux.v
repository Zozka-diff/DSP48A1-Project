module mux (A,B,C,out,opcode);
input [47:0] A,B,C;
input [1:0] opcode;
output reg [47:0] out;

always @(*)begin
case (opcode)
0 : out = 0; 
1 : out = C;
2 : out = B;
3 : out = A;
endcase
end

endmodule