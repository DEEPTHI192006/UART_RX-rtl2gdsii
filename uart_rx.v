`timescale 1ns/10ps
module uart_rx(clk,rst,rx_in,rx_done,rx_data);
input clk,rst,rx_in;
output rx_done;
output [7:0] rx_data;
parameter clk_per_bit=87;
parameter Ideal=3'd0,Rx_Start=3'd1,Rx_data=3'd2,Rx_stop=3'd3,Rx_clean=3'd4;
integer BC=0;//no. of bits per clk
integer bitc=0;//totally 8 bits we need for data storage
reg [7:0] shift_reg;
reg rx_done_temp;
reg [2:0] state;
always@(posedge(clk) or negedge(rst))
begin
if(!rst)
begin
state<=Ideal;
BC<=0;
rx_done_temp<=0;
 bitc<=0;
shift_reg<=0;

end

else
begin
case(state)
Ideal:
begin
BC<=0;
rx_done_temp<=0;
bitc<=0;
if(rx_in==0)
state<=Rx_Start;
else
state<=Ideal;
end

Rx_Start:
begin
if(BC==(clk_per_bit-1)/2)//43
begin
if(rx_in==0)begin
state<=Rx_data;
BC<=0;
end
else
state<=Ideal;

end
else//till 43 BC increment aagum
begin
BC<=BC+1;
state<=Rx_Start;
end

end

Rx_data:
begin
if(BC<(clk_per_bit-1))//less than 87 vara
begin
BC<=BC+1;
state<=Rx_data;
end

else
begin
BC<=0;
shift_reg[bitc]<=rx_in;
if(bitc<7)begin
bitc<=bitc+1;
state<=Rx_data;
end

else
begin
bitc<=0;
state<=Rx_stop;
end

end

end


Rx_stop:
begin
if(BC<(clk_per_bit-1))
begin
BC<=BC+1;
state<=Rx_stop;
end
else begin
rx_done_temp<=1'b1;
BC<=0;
state<=Rx_clean;
end
end
Rx_clean:begin
rx_done_temp<=1'b0;
state<=Ideal;
end
default:state<=Ideal;
endcase
end
end
assign rx_done=rx_done_temp;
assign rx_data=shift_reg;
endmodule
