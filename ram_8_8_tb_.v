`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02.12.2026 19:10:52
// Design Name: 
// Module Name: ram_8_8_tb_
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


module ram_8_8_tb_(

    );
    reg clk,rst,we,cs,oe;
    reg [2:0] addr;
    reg [7:0] data_temp;
    wire [7:0] data;
    
    reg cs1,cs2,cs3,cs4;
    
    ram_8_8 dut1(clk,rst,we,cs,oe,addr,data);
    ram_8_8 dut2(clk,rst,we,cs,oe,addr,data);
    ram_8_8 dut3(clk,rst,we,cs,oe,addr,data);
    ram_8_8 dut4(clk,rst,we,cs,oe,addr,data);
    
    always@(*)
    if(addr == 2'b00)
       begin
       cs1 = 1'b1;
       cs2 = 1'b0;
       cs3 = 1'b0;
       cs4 = 1'b0; 
       end
       
       else if(addr == 2'b01)
       begin
       cs1 = 1'b0;
       cs2 = 1'b1;
       cs3 = 1'b0;
       cs4 = 1'b0; 
       end
       
          else if(addr == 2'b10)
          begin
       cs1 = 1'b0;
       cs2 = 1'b0;
       cs3 = 1'b1;
       cs4 = 1'b0; 
       end 
       
          else if(addr == 2'b11)
          begin 
       cs1 = 1'b0;
       cs2 = 1'b0;
       cs3 = 1'b0;
       cs4 = 1'b1;
       end  
    
    
    initial 
      begin 
      {clk,rst,we,cs,oe,addr,data_temp} = 0;
      end 
      always #5 clk = ~clk;
      
      initial 
        begin 
        @(negedge clk)
        rst = 1;
        @(negedge clk)
        rst = 0;
        @(negedge clk)
        we = 1'b1;
        cs = 1'b1;
        data_temp = 8'b1101_0111;
        addr = 2'b0;
        
        @(negedge clk)
        we = 1'b0;
        cs = 1'b1;
        addr = 0;
        oe = 1;
        #20;
        $finish;
        end 
        assign data = data_temp;
        
        
endmodule
