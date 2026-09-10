`timescale 1ns / 1ps

////////////////////////////////////////////////////////////////////////////////
// Author: Shashank Tiwari
// Project: Verible Test Repo
// Last Modified: 2022-08-01
// Module Name: correct_format
// Description: 
// This is a correct format of code,
// with multiline comments and width under
// 120 characters.
////////////////////////////////////////////////////////////////////////////////

module correct_format
(
        input wire clk,
        input wire rst,
        input wire [7:0] data_in,
        input wire en,

        output reg [7:0] data_out
);

/*
 * This is a correct format of code,
 * with multiline comments and width under
 * 120 characters.
 */
always @(posedge clk)
begin
        if (!rst)
                data_out <= 8'b0;
        else if (en)
                data_out <= data_in;
end

endmodule
