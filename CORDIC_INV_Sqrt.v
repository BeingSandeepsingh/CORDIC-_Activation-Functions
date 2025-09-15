`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 19.08.2025 10:45:21
// Design Name: 
// Module Name: CORDIC_INV_Sqrt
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


module CORDIC_INV_Sqrt#(parameter N=15)(
input clk,rst,EN,
input signed [23:0] x0,y0,
output reg signed [23:0] Sqrt_OUT,
output reg done

    );
    

 
reg [2:0] CS,NS;

 
 reg signed [23:0] zi;



 reg signed [23:0] xi,t1,t2;
 reg signed [23:0] yi,yn,zn;
 
 reg [3:0] i;

 wire [30:0] LUT [N-1:0];
    assign LUT[0] = 31'b0000000000000001100100100001111;
    assign LUT[1] = 31'b0000000000000000111011010110001;
    assign LUT[2] = 31'b0000000000000000011111010110110;
    assign LUT[3] = 31'b0000000000000000001111111010101;
    assign LUT[4] = 31'b0000000000000000000111111111010;
    assign LUT[5] = 31'b0000000000000000000011111111111;
    assign LUT[6] = 31'b0000000000000000010011111111111;
    assign LUT[7] = 31'b0000000000000000000000111111111;
    assign LUT[8] = 31'b0000000000000000000000011111111;
    assign LUT[9] = 31'b0000000000000000000000001111111;
    assign LUT[10] = 31'b0000000000000000000000000011111;
    assign LUT[11] = 31'b0000000000000000000000000010000;
    assign LUT[12] = 31'b0000000000000000000000000000111;
    assign LUT[13] = 31'b0000000000000000000000000000011;
    assign LUT[14] = 31'b0000000000000000000000000000010;
 
localparam S_0  = 3'b000;
localparam S_1  = 3'b001;
localparam S_2  = 3'b010;
localparam S_3  = 3'b011;
localparam S_two_ass  = 3'b100;

 
     
    
     always @(posedge clk or posedge rst) begin
        if (rst) 
            CS <= S_0;
        else if (EN) 
            CS <= NS;
    end

always@(posedge clk) begin
   if (rst) begin
         i <=0;
         zi<=0;
         xi<=x0;
         yi<=y0;
         Sqrt_OUT<=0;
         yn<=0;
         done<=0;
   end else if (EN) begin

 case(CS) 

 S_0: begin    
         i <=0;
         xi<=x0;
         yi<=y0;
         zi<=0;
         Sqrt_OUT<=0;
         yn<=0;
         
         done<=0;
      end    
 S_two_ass: begin  
              t1<=~(xi>>i)+24'b000000000000001000000000;
              t2<=~(yi>>i)+24'b000000000000001000000000;   
 
       end

 
      
 S_1 : begin     
        if(yi[23]==1) begin
          xi<=xi+t1;
          yi<=yi+(xi>>i);
          zi<=zi-LUT[i];
          end
        else begin  
          xi<=xi+(yi>>i);
          yi<=yi+t2;
          zi<=zi+LUT[i];
          end
       end   
  S_2: begin     
          if (i<(N-1)) begin
            i<=i+1;
           end  
         else begin  
             end
       end      
  S_3:
       begin     
           Sqrt_OUT<=xi;
           yn<=0;
           zn<=zi;
           done<=1;
       end    

 endcase      
 end
 end
 
 always@ (*) begin
   
   NS=S_0;
   case(CS) 
   
 S_0: begin    
         NS=S_two_ass;
      end    
 S_two_ass: begin     
           NS=S_1;
            end
 
 
 
 S_1 : begin     
        NS=S_2; 
       end  
  S_2: begin     
          if (i<(N-1)) begin
            NS=S_two_ass;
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