`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02.09.2025 15:11:59
// Design Name: 
// Module Name: MUL_CORDIC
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


module MUL_CORDIC#(parameter N=15)(
input clk,rst,EN,
input signed [31:0] x0,
input signed [31:0] z0,
output reg signed [31:0] xn,
output reg signed [31:0] yn_MUL_OUT,
output reg signed [31:0] zn,
output reg done

    );
    
    

reg signed [31:0] zi;



reg signed [31:0] xi;
reg signed [31:0] yi;

reg [3:0] i;


wire [31:0] LUT [N:0];

// Assign values to the LUT elements 2^-i
    assign LUT[0] = 32'b00000000000000010000000000000000;
    assign LUT[1] = 32'b00000000000000001000000000000000;
    assign LUT[2] = 32'b00000000000000000100000000000000;
    assign LUT[3] = 32'b00000000000000000010000000000000;
    assign LUT[4] = 32'b00000000000000000001000000000000;
    assign LUT[5] = 32'b00000000000000000000100000000000;
    assign LUT[6] = 32'b00000000000000000000010000000000;
    assign LUT[7] = 32'b00000000000000000000001000000000;
    assign LUT[8] = 32'b00000000000000000000000100000000;
    assign LUT[9] = 32'b00000000000000000000000010000000;
    assign LUT[10] = 32'b00000000000000000000000001000000;
    assign LUT[11] = 32'b00000000000000000000000000100000;
    assign LUT[12] = 32'b00000000000000000000000000010000;
    assign LUT[13] = 32'b00000000000000000000000000001000;
    assign LUT[14] = 32'b00000000000000000000000000000100;
    assign LUT[15] = 32'b00000000000000000000000000000010;



reg [1:0] CS,NS;

localparam S_0  = 2'b00;
localparam S_1  = 2'b01;
localparam S_2  = 2'b10;
localparam S_3  = 2'b11;

   
    
    
    
    
    
    
    
    
     always @(posedge clk or posedge rst) begin
        if (rst) 
            CS <= S_0;
        else if (EN) 
            CS <= NS;
    end

always@(posedge clk) begin
   if (rst) begin
         i <=0;
         yi<=0;
         xi<=x0;
         zi<=z0;
         xn<=0;
         yn_MUL_OUT<=0;
         done<=0;
   end else if (EN) begin

 case(CS) 

 S_0: begin    
        i <=0;
         yi<=0;
         xi<=x0;
         zi<=z0;
         xn<=0;
         yn_MUL_OUT<=0;
         
         
         done<=0;
      end    
 S_1 : begin     
        if(zi[31]==1) begin
          xi<=xi;
          yi<=yi-(xi>>i);
          zi<=zi+LUT[i];
          end
        else begin  
          xi<=xi;
          yi<=yi+(xi>>i);
          zi<=zi-LUT[i];
          end
       end   
  S_2: begin     
          if (i<N) begin
            i<=i+1;
           end  
         else begin  
             end
       end      
  S_3:
       begin     
           xn<=xi;
           yn_MUL_OUT<=yi;
           zn<=0;
           done<=1;
       end    

 endcase      
 end
 end
 
 always@ (*) begin
   
   NS=S_0;
   case(CS) 
   
 S_0: begin    
         NS=S_1;
      end    
 S_1 : begin     
        NS=S_2; 
       end  
  S_2: begin     
          if (i<N) begin
            NS=S_1;
           end  
         else begin  
            NS=S_3;
             end
       end      
  S_3:
       begin     
           NS=S_3;
       end
  endcase     
   end        
  
endmodule

