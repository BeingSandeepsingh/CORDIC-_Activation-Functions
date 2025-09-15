`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 19.08.2025 10:59:34
// Design Name: 
// Module Name: Inv_Sqrt_TB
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


module InvSqrt_TB();
reg clk,rst,EN;
reg signed [23:0] x0,y0;
wire signed [23:0] INV_Sqrt_OUT;
wire done;


InvSqrt SR_1(clk,rst,EN,x0,y0,INV_Sqrt_OUT,done);

always begin
    clk = 1; #30;  // High for 30ns
    clk = 0; #30;  // Low for 30ns
end

initial begin

    EN = 1;  // Enable 
    rst = 1;  // Apply reset
    #30;  
//    x0=24'b000000000000010010011001;// 2.3
    x0=24'b000000000000001110011001;//1.8
    
//    y0=24'b000000000000001001100110;// 1.2
    y0=24'b000000000000011100000000;// 3.5
    rst = 0;  // Release reset
    #100;
    
    
//    z0 = 32'b0000000000000000100000000000000; // 0.25
    #1000000;
    EN = 0;  // Disable after testing

    $finish;
end





endmodule