`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02.12.2026 18:46:30
// Design Name: 
// Module Name: ram_8_8
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module ram_8_8(
input clk,rst,we,cs,oe,input [2:0] add,
inout [7:0] data

    );
    
    reg [7:0] mem [0:7];
    reg [7:0] temp_data;
    integer i;
    
    always@(posedge clk)
    begin 
    if(rst) begin 
    for(i = 0;i<7;i=i+1)
    mem[i] <= 0;
    end 
    else if(we && cs)
    mem[add] <= data;
    else if(cs && !we)
    temp_data <= mem[add];
    end 
    
    assign data = (!we && cs && oe) ? temp_data : 'bz;

    
   
endmodule
