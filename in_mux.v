module in_mux (in1,in2,out);
parameter sel = "DIRECT";
parameter width = 18;
input [width-1:0] in1,in2;
output reg [width-1:0] out;

always @(*) begin
case (sel)
"DIRECT" : out = in1;
"CASCADE" : out = in2;
"OPMODE5" : out = in1; 
"CARRYIN" : out = in2;
default : out = 0;
endcase
end
endmodule