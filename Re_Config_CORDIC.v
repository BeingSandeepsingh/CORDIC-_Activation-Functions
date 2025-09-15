`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02.09.2025 03:05:31
// Design Name: 
// Module Name: Re_Config_CORDIC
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


module Re_Config_CORDIC(
  input clk,rst,EN,
  input [31:0] X,
  input [2:0] sel,
  output reg [31:0] OUT,
  output reg done
 );
 
 reg [3:0] CS,NS;

localparam S_0  = 4'b0000;
localparam S_1  = 4'b0001;
localparam S_Sig_Swish  = 4'b0010;
localparam S_Sig_Swish_rst  = 4'b0011;
localparam S_Sig_out  = 4'b0100;
localparam S_tanh_out  = 4'b0101;
localparam S_mul_rst  = 4'b0110;
localparam S_mul_Swish_GELU  = 4'b0111;
localparam S_mul  = 4'b1000;
localparam S_Swish_GELU_SELU_out  = 4'b1001;
localparam S_Sig_GELU  = 4'b1010;
localparam S_RELU  = 4'b1011;
localparam S_Sig_Swish_div  = 4'b1100;
localparam S_Sig_out_f  = 4'b1101;

 
 wire signed [31:0] xn1,yn1,zn1,xn2,yn2,zn2,xn,yn_MUL_OUT,zn; 
 wire done1,done2,done3;
 reg EN1,EN2,EN3,rst1,rst2;
 reg  signed [31:0]  temp,temp_mul1,temp_mul2,OUT_Sig,ex;
 
 cosh_sinh CS1(clk,rst,EN1,temp,xn1,yn1,zn1,done1);   
 DIV_CORDIC D1(clk,rst1,EN2,xn1,yn1,xn2,yn2,zn2,done2);
 MUL_CORDIC MC1(clk,rst2,EN3,temp_mul1,temp_mul2,xn,yn_MUL_OUT,zn,done3);
 
 always @(posedge clk or posedge rst) begin
        if (rst) 
            CS <= S_0;
        else if (EN) 
            CS <= NS;
    end

 always@(posedge clk) begin


   if (rst) begin
         EN1<=0;
         EN2<=0;
         done<=0;
         rst1<=1;
         rst2<=1;
         
         OUT<=32'b0;
         OUT_Sig<=32'b0;
         temp<=32'b0;
   end else if (EN) begin

 case(CS)          
        S_0: begin    
         EN1<=0;
         EN2<=0;
         done<=0;
         OUT<=32'b0;
         OUT_Sig<=32'b0;
         temp<=32'b0;
      end  
      
       S_1: begin if(sel==3'd0 ) begin // tanh(x)
              temp<=X; 
              end
            else if(sel==3'd1||sel==3'd2) begin   // sigmoid,swish
              temp<=X>>1; 
            end
            else if(sel==3'd3) begin            // GELU
              temp_mul1<=X; 
              temp_mul2<=32'b00000000000000011011010011101110;
              
            end
            else if(sel==3'd4) begin            // SELU
                   temp_mul1<=32'b00000000000000010000110011111011;//lambda=1.0579
                   temp_mul2<=X;
                   end
            else  begin   // RELU
            end
            end
       S_Sig_Swish: 
          begin
           if (done1!=1) begin
                 EN1<=1;
                    end
           else begin 
                 EN1<=0;        
                 end
          end 
        S_Sig_Swish_rst: 
          begin    
            rst1<=1;
           end 
        S_Sig_Swish_div:   
               begin                
                     if (done1==1 && done2!=1 ) begin
                         EN2<=1;
                         rst1<=0;
                         end
                     else begin         
                         EN2<=0;
                          end
                 end
           S_Sig_out: begin        
                       OUT_Sig<=(zn2+32'b00000000000000010000000000000000)>>1;
                  end
           S_Sig_out_f: begin       
                           OUT<=OUT_Sig;
                        end
           S_tanh_out: begin       
                          OUT<=zn2;
                          done<=1;
                       end
           S_mul_rst: begin if(done3!=0)  begin   
                        rst2<=1;end
                        else begin
                              end
                      end  
           S_mul_Swish_GELU: begin            
                           temp_mul1<=X;
                           temp_mul2<=OUT_Sig;
                        end
           S_mul:    begin         
                       if (done3!=1 ) begin
                         EN3<=1;
                         rst2<=0;
                         end
                     else begin         
                         EN3<=0;
                          end
                       end
           S_Swish_GELU_SELU_out: begin            
                          OUT<=yn_MUL_OUT;
                          done<=1;
                        end
           S_Sig_GELU:     begin             
                                temp<=yn_MUL_OUT;
                           end
           S_RELU:    begin             
                            if (X[31]==0)begin
                              OUT<=X;
                              done<=1;
                               end
                             else begin  
                              OUT<=0;
                              done<=1;
                              end
                      end        
    endcase                  
    end
    end                
         
 always@(*) begin
  NS =S_0; 
 case(CS) 

 S_0: begin    
        NS=S_1;
      end  
 S_1: begin     
         begin if(sel==3'd0 ) begin // tanh(x)
            NS=S_Sig_Swish;
              end
            else if(sel==3'd1||sel==3'd2) begin   // sigmoid,swish
            NS=S_Sig_Swish; 
            end
            else if(sel==3'd3) begin            // GELU
              NS=S_mul;
            end
            else if(sel==3'd4) begin            // SELU
                  NS=S_mul;
            end
            else  begin   // RELU
                  NS=S_RELU;
            end
            end
       
      end
 S_Sig_Swish: begin
           if (done1==1 && done2!=1) begin
                NS=S_Sig_Swish_rst;
                    end
           else begin 
                NS=S_Sig_Swish;     
                 end
      end           
 S_Sig_Swish_rst: begin     
                       NS=S_Sig_Swish_div;
                    end

 S_Sig_Swish_div: begin                
           if (done1==1 && done2!=1 ) begin
               NS=S_Sig_Swish_div;
                    end
           else if (sel==3'd0) begin         
                NS=S_tanh_out;
                 end
           else if (sel==3'd1||sel==3'd2||sel==3'd3) begin         
                NS=S_Sig_out;
                 end      
           else  begin         
                NS=S_Sig_Swish_div;
                 end      
      end           
  S_tanh_out: begin  
            NS=S_tanh_out;
       end     
  S_Sig_out: begin  
              if (sel==3'd1) begin
                     NS=S_Sig_out_f;
               end     
              else if (sel==3'd2) begin
                     NS=S_mul_Swish_GELU;     
             end  
             else if( sel==3'd3) begin
                    NS=S_mul_Swish_GELU;
             end
             else begin
                   NS=S_Sig_out;
                end
             end
  S_Sig_out_f: begin           
                 NS=S_Sig_out_f;
               end  
  S_mul_Swish_GELU: begin              
                     NS=S_mul_rst;
                    end 
  S_mul_rst: begin if(done3!=0)  begin   
                        NS=S_mul_rst;end
                        else begin
                        NS=S_mul;
                              end
                      end
  S_mul: begin          
              if (done3!=1 ) begin
                         NS=S_mul;
                         end
                     else if(done2!=1 && sel==3'd3)  begin         
                        NS=S_Sig_GELU;
                          end
                     else begin         
                        NS= S_Swish_GELU_SELU_out;
                          end     
               end
  S_Sig_GELU: begin             
                NS=S_Sig_Swish;    
              end
  S_Swish_GELU_SELU_out: begin               
                            NS=S_Swish_GELU_SELU_out;
                         end

   S_RELU:begin
              NS=S_RELU;
           end
           
  endcase    
 end    
    endmodule
