`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04.09.2025 16:33:52
// Design Name: 
// Module Name: Re_Config_CORDIC_TB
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


module Re_Config_CORDIC_TB( );
  reg clk,rst,EN;
  reg [31:0] X;
  reg [2:0] sel;
  wire [31:0] OUT;
  wire done;
  
  Re_Config_CORDIC C1(clk,rst,EN,X,sel,OUT,done);
  
 always begin
    clk = 1; #30;  // High for 30ns
    clk = 0; #30;  // Low for 30ns
end


initial begin

    EN = 1;  // Enable 
    rst = 1;  // Apply reset
    #30;  
//    x0=24'b000000000000010010011001;// 2.3
    X=32'b00000000000000011011010011101110;//1.702
    sel=3'd3;// GELU
    rst=0;
    
    #1000000;
    EN = 0;  // Disable after testing

    $finish;
end

    
    

endmodule
