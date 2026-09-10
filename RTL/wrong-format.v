`timescale 1ns / 1ps

module wrong_format
(
input wire clk,
input wire rst,
input wire [7:0] data_in,
output wire [7:0] data_out
);

always @(posedge clk or posedge rst)
begin          
if (rst)                                  
begin
data_out <= 8'b0;
end             
else   
begin                                                            
data_out <= data_in;
end     
end           
endmodule                    

// This is wrong format with alot of comments (exceeding 120 characters) in width and no proper indentation, alot of redundant whitespaces is also added to see if git actions trims it down. Vishnu is super gay.

