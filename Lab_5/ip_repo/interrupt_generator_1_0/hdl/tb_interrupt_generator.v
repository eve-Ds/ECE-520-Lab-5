`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/16/2026 03:10:19 PM
// Design Name: 
// Module Name: tb_interrupt_generator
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


module tb_interrupt_generator;
    reg sys_clk;
    reg sys_rst;
    reg int_en;
    reg int_clr;
    reg sig_in;
    
    wire int_out;
    
interrupt_generator uut (
    .sys_clk (sys_clk),
    .sys_rst (sys_rst),
    .int_en  (int_en),
    .int_clr (int_clr),
    .sig_in  (sig_in),
    .int_out (int_out)
);

integer count;

always #10 sys_clk = ~sys_clk;

// count rising edges of int_out
always @(posedge int_out) begin
    count = count + 1;
end

initial begin
    count   = 0;
    sys_clk = 0;
    sys_rst = 1; //Active high 
    int_en  = 0;
    int_clr = 0;
    sig_in  = 0;

    
    
// Assert the reset signal for 5 consecutive clock cycles
    repeat (5) @(posedge sys_clk);
    @(negedge sys_clk);
    sys_rst = 1'b0;
    
    if (int_out == 1'b0)
        $display("PASS: cleared.");
    else
        $display ("FAIL: reset did not clear.");
        
// Assert sig_in for 5 clk cycles while int_en = 1
// verify int_out becomes high, detect only one event

    @(negedge sys_clk);
    int_en = 1'b1;
    sig_in = 1'b1;
    
    repeat (5) @(posedge sys_clk);
    
    @(negedge sys_clk);
    sig_in = 1'b0;
    
    if (int_out == 1'b1)
        $display("PASS: Interrupt assereted for event enabled");
    else
        $display("FAIL: Interrupt did not assert");
    
    if (count == 1)
        $display("PASS: only one event detected");
    else
        $display("FAIL: More than one interrupt was generated.");

//Verify once int_out is asserted, it remains high until int_clr is asserted
    repeat (3) @(posedge sys_clk);
    if (int_out == 1'b1)
        $display("PASS: int_out remains high until cleared.");
    else
        $display("FAIL: int_out did not remain high.");
   @(negedge sys_clk);
   int_clr = 1'b1;
   
   @(posedge sys_clk);
   
   @(negedge sys_clk);
   int_clr = 1'b0;
   
   if(int_out == 1'b0)
    $display("PASS: int_out cleared by int_clr.");
   else
    $display("FAIL: int_out did not clear.");
    
//assert sig_in for 5 clk cycles int_en = 0 and int_out not high
    @(negedge sys_clk);
    int_en = 1'b0;
    sig_in = 1'b1;
    
    repeat(5) @(posedge sys_clk);
    
    @(negedge sys_clk);
    sig_in = 1'b0;
    
    if (int_out == 1'b0)
        $display("PASS: int_en = 0, no interrupt generated");
    else 
        $display("FAIL: interrupt generated when int_en = 0.");

    $finish;
    end
    

endmodule
