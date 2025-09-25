module reg_mux_Async (in,en,clk,out,rst);
parameter sel=1;
parameter width = 18;
input clk,rst,en;
input [width-1:0] in;
output reg [width-1:0] out;
generate 
if (sel) 
 always @(posedge clk or posedge rst) begin
if (rst)
out <= 0;
else if (en)
out <= in;
end

else always @(*) begin
out = in;
end
endgenerate
endmodule