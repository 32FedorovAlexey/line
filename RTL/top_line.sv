module top_line  ( 
                   input  clk,
                   output v_sync,
                   output h_sync,
                   output r_pin,
                   output g_pin,
                   output b_pin
                 );
                   
                   
         vga vga_i
                   ( 
                    .clk(clk),
                    .rst(1'b0),                           
                    .h_sync(h_sync),
                    .v_sync(v_sync),
                    .x(x),
                    .y(y)
                   );                   
   
	 	
   wire [9:0] x,y;
  wire                  line_out0; 
    
    // drawing a pyramid
  
  // drawing the  basics  
   line  line0 (.clk         (clk), 
                 .start_frame ((x == 0) & (y == 0)),    
                 .x           (x),
                 .y           (y),
                 .x1          (10'd319),
                 .y1          (09'd380),
                 .x2          (10'd200),
                 .y2          (09'd350),
                 .out         (line_out0)

                );  
     
   wire                  line_out1; 
    line  line1 ( .clk         (clk), 
                 .start_frame ((x == 0) & (y == 0)),    
                 .x           (x),
                 .y           (y),
                 .x1          (10'd200),
                 .y1          (09'd350),
                 .x2          (10'd380),
                 .y2          (09'd319),
                 .out         (line_out1)
                ); 

    wire                  line_out2; 
    line  line2 (.clk         (clk), 
                 .start_frame ((x == 0) & (y == 0)),    
                 .x           (x),
                 .y           (y),
                 .x1          (10'd380),
                 .y1          (09'd319),
                 .x2          (10'd319),
                 .y2          (09'd380),
                 .out         (line_out2)
                );         

// the edges of the pyramid
    wire                  line_out3; 
    line  line3 (.clk         (clk), 
                 .start_frame ((x == 0) & (y == 0)),    
                 .x           (x),
                 .y           (y),
                 .x1          (10'd300),
                 .y1          (09'd080),
                 .x2          (10'd319),
                 .y2          (09'd380),
                 .out         (line_out3)
                );                                  
    
    wire                  line_out4; 
    line  line4 (.clk         (clk), 
                 .start_frame ((x == 0) & (y == 0)),    
                 .x           (x),
                 .y           (y),
                 .x1          (10'd300),
                 .y1          (09'd080),
                 .x2          (10'd200),
                 .y2          (09'd350),
                 .out         (line_out4)
                );                                  

    wire                  line_out5; 
    line  line5 (.clk         (clk), 
                 .start_frame ((x == 0) & (y == 0)),    
                 .x           (x),
                 .y           (y),
                 .x1          (10'd300),
                 .y1          (09'd080),
                 .x2          (10'd380),
                 .y2          (09'd319),
                 .out         (line_out5)
                );                           

                                       

     assign r_pin  =  line_out0 | line_out1 | line_out2 | line_out3 | line_out4 | line_out5  ;
     assign g_pin  =  line_out0 | line_out1 | line_out2 | line_out3 | line_out4 | line_out5  ;
     assign b_pin  =  line_out0 | line_out1 | line_out2 | line_out3 | line_out4 | line_out5  ; 
 
//	assign r_pin = (x == 10'd10);
//   assign g_pin = (x == 10'd10);
//	assign b_pin = (x == 10'd10); 
	
endmodule 