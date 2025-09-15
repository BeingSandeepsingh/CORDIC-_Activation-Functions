`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 19.08.2025 00:39:07
// Design Name: 
// Module Name: DIV_CORDIC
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


module DIV_CORDIC#(parameter N=15)(
input clk,rst,EN,
input signed [31:0] x0,
input signed [31:0] y0,
output reg signed [31:0] xn,
output reg signed [31:0] yn,
output reg signed [31:0] zn_DIV_OUT,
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
         zi<=0;
         xi<=x0;
         yi<=y0;
         xn<=0;
         yn<=0;
         done<=0;
   end else if (EN) begin

 case(CS) 

 S_0: begin    
         i <=0;
         xi<=x0;
         yi<=y0;
         zi<=0;
         xn<=0;
         yn<=0;
         
         done<=0;
      end    
 S_1 : begin     
        if(yi[31]==1) begin
          xi<=xi;
          yi<=yi+(xi>>i);
          zi<=zi-LUT[i];
          end
        else begin  
          xi<=xi;
          yi<=yi-(xi>>i);
          zi<=zi+LUT[i];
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
           yn<=yi;
           zn_DIV_OUT<=zi;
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

// wire signed [31:0] x0;
//assign x0 = 32'b00000000000000010000000000000000;

//wire signed [31:0] y0;
//assign y0 = 32'b00000000000000000000000000000000;

//wire signed [31:0] x1;
//assign x1 = 32'b00000000000000010000000000000000;

//wire signed [31:0] y1;
//assign y1 = 31'b00000000000000000000000000000000+(31'b00000000000000010000000000000000)>>1;


//    assign LUT[0] = 32'b00000000000000001100100100001111;
//    assign LUT[1] = 32'b00000000000000000111011010110001;
//    assign LUT[2] = 32'b00000000000000000011111010110110;
//    assign LUT[3] = 32'b00000000000000000001111111010101;
//    assign LUT[4] = 32'b00000000000000000000111111111010;
//    assign LUT[5] = 32'b00000000000000000000011111111111;
//    assign LUT[6] = 32'b00000000000000000010011111111111;
//    assign LUT[7] = 32'b00000000000000000000000111111111;
//    assign LUT[8] = 32'b00000000000000000000000011111111;
//    assign LUT[9] = 32'b00000000000000000000000001111111;
//    assign LUT[10] = 32'b00000000000000000000000000011111;
//    assign LUT[11] = 32'b00000000000000000000000000010000;
//    assign LUT[12] = 32'b00000000000000000000000000000111;
//    assign LUT[13] = 32'b00000000000000000000000000000011;
//    assign LUT[14] = 32'b00000000000000000000000000000010;

//    assign LUT[0] = 32'b0;
//    assign LUT[1] = 32'b00000000000000001000101101000011;
//    assign LUT[2] = 32'b00000000000000000100000101000111;
//    assign LUT[3] = 32'b00000000000000000010000000100111;
//    assign LUT[4] = 32'b00000000000000000001000000000000;
//    assign LUT[5] = 32'b00000000000000000000100000000000;
//    assign LUT[6] = 32'b00000000000000000000001111111110;
//    assign LUT[7] = 32'b00000000000000000000000111111111;
//    assign LUT[8] = 32'b00000000000000000000000011111111;
//    assign LUT[9] = 32'b00000000000000000000000001111111;
//    assign LUT[10] = 32'b00000000000000000000000000111111;
//    assign LUT[11] = 32'b00000000000000000000000000011111;
//    assign LUT[12] = 32'b00000000000000000000000000010000;
//    assign LUT[13] = 32'b00000000000000000000000000000111;
//    assign LUT[14] = 32'b00000000000000000000000000000011;
//    assign LUT[15] = 32'b00000000000000000000000000000010;