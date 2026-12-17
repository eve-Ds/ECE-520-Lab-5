`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/09/2026 07:54:28 PM
// Design Name: 
// Module Name: interrupt_generator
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

//All registers must be positive edge-triggered 

module interrupt_generator(
    input wire sys_clk,
    input wire sys_rst, // active high
    input wire int_en, 
    input wire int_clr,
    input wire sig_in,
    
    output reg int_out
    );
    
    //Detect the rising edge of sig_in 
    reg sig_in_detect;
    
    always @(posedge sys_clk) begin
        if (sys_rst) begin //sys_rst is active high
            int_out       <= 0;
            sig_in_detect <= 0;
         end
         else begin
            sig_in_detect <= sig_in;
            
            //Assert int_clr to clear software
            if(int_clr) begin
                int_out <= 0;
            end
         //detect the rising edge
         else if (int_en & sig_in & !sig_in_detect)begin
            int_out <= 1'b1;
         end
      end
    end
endmodule
