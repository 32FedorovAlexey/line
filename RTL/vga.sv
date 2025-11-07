// модуль генерации сигналов для монитора vga 640 x 480 x 60
// модуль рассчитан на входную частоту сигнала CLK - 50 МГц
// 
 
module vga
          ( input clk,
            input rst,        // сигнал нужен для моделирования при имплементации можно установить в "0" 
	         output h_sync,
	         output v_sync,
	         output [9:0] x,
            output [9:0] y
	       );

  reg   pix_clk = 1'b0;
  logic vl, vf;
  logic [9:0] pos_x, pos_y;
  
  
  always_ff @(posedge clk)
  pix_clk <= ~pix_clk;
  
  always_ff @(posedge pix_clk)
    if (rst)  begin
      pos_x <= 10'd975;                             // загружаем "волшебные" цифры. Это необходимио для формирования  
      pos_y <= 10'd990;                             //  паузы между фронтом синхросигнала и началом видимого поля
    end  
    else if (~(pos_x == 10'd752)) 
        pos_x <= pos_x + 1'b1;
      else begin
        pos_x <= pos_x + 10'd223;
        if (pos_y == 10'd492)
          pos_y <= pos_y + 10'd499;
        else pos_y <= pos_y + 1'b1;  
      end  

    assign h_sync = ((pos_x < 10'd975) & (pos_x > 10'd656))? 1'b0 : 1'b1;
    assign v_sync = ((pos_y < 10'd991) & (pos_y > 10'd490))? 1'b0 : 1'b1;
    
    assign x = pos_x;
    assign y = pos_y;
  
endmodule