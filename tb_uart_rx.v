
`timescale 1ns/10ps

module tb_uart_rx ();

  parameter c_CLOCK_PERIOD_NS = 100;      
  parameter c_CLKS_PER_BIT    = 87;
  parameter c_BIT_PERIOD      = 8700;    
  
  reg r_Clock = 0;
  reg r_Reset = 0;
  reg r_Rx_Serial = 1;
  wire w_Rx_Done;
  wire [7:0] w_Rx_Data;
  
  // Test data bytes
  reg [7:0] test_byte;
  integer test_count;
  integer pass_count;
  integer fail_count;
  
  initial begin
    test_count = 0;
    pass_count = 0;
    fail_count = 0;
  end

  
  task UART_WRITE_BYTE;
    input [7:0] i_Data;
    integer ii;
    begin
      
  
      r_Rx_Serial = 1'b0;
      #(c_BIT_PERIOD);
      
  
      for (ii=0; ii<8; ii=ii+1)
        begin
          r_Rx_Serial = i_Data[ii];
          #(c_BIT_PERIOD);
        end
      
  
      r_Rx_Serial = 1'b1;
      #(c_BIT_PERIOD);
    end
  endtask
  
  
  task CHECK_BYTE;
    input [7:0] expected;
    begin
  
      @(posedge w_Rx_Done);
      #100;
      test_count = test_count + 1;
      if (w_Rx_Data == expected) begin
        $display("Test %0d PASSED - Expected: 0x%h, Received: 0x%h", 
                 test_count, expected, w_Rx_Data);
        pass_count = pass_count + 1;
      end else begin
        $display("Test %0d FAILED - Expected: 0x%h, Received: 0x%h", 
                 test_count, expected, w_Rx_Data);
        fail_count = fail_count + 1;
      end
    end
  endtask

  
  uart_rx UART_RX_INST
    (.clk(r_Clock),
     .rst(r_Reset),
     .rx_in(r_Rx_Serial),
     .rx_done(w_Rx_Done),
     .rx_data(w_Rx_Data)
     );

  
  always
    #(c_CLOCK_PERIOD_NS/2) r_Clock = ~r_Clock;

    initial
    begin
      $display("========================================");
      $display("UART Receiver Verification Starting...");
      $display("Clock: 50 MHz, Baud: 115200");
      $display("========================================");
      
  
      r_Reset = 0;
      r_Rx_Serial = 1;
      #200;
      
  
      r_Reset = 1;
      #200;
      
  
      repeat(10) @(posedge r_Clock);
      
  
      $display("\nTest 1: Sending byte 0x3F");
      test_byte = 8'h3F;
      fork
        UART_WRITE_BYTE(test_byte);
        CHECK_BYTE(test_byte);
      join
      
  
      repeat(50) @(posedge r_Clock);
      
  
      $display("\nTest 2: Sending byte 0xAB");
      test_byte = 8'hAB;
      fork
        UART_WRITE_BYTE(test_byte);
        CHECK_BYTE(test_byte);
      join
      
 
      repeat(50) @(posedge r_Clock);
      
 
      $display("\nTest 3: Sending byte 0x00");
      test_byte = 8'h00;
      fork
        UART_WRITE_BYTE(test_byte);
        CHECK_BYTE(test_byte);
      join
      
 
      repeat(50) @(posedge r_Clock);
      
 
      $display("\nTest 4: Sending byte 0xFF");
      test_byte = 8'hFF;
      fork
        UART_WRITE_BYTE(test_byte);
        CHECK_BYTE(test_byte);
      join
      
 
      repeat(50) @(posedge r_Clock);
      
 
      $display("\nTest 5: Sending byte 0x55");
      test_byte = 8'h55;
      fork
        UART_WRITE_BYTE(test_byte);
        CHECK_BYTE(test_byte);
      join
      
 
      repeat(50) @(posedge r_Clock);
      
 
      $display("\nTest 6: Sending byte 0xAA");
      test_byte = 8'hAA;
      fork
        UART_WRITE_BYTE(test_byte);
        CHECK_BYTE(test_byte);
      join
      
 
      repeat(50) @(posedge r_Clock);
      
 
      $display("\nTest 7: Sending byte 0xC3");
      test_byte = 8'hC3;
      fork
        UART_WRITE_BYTE(test_byte);
        CHECK_BYTE(test_byte);
      join
      
 
      repeat(100) @(posedge r_Clock);
      
 
      $display("\n========================================");
      $display("UART Receiver Verification Complete");
      $display("========================================");
      $display("Total Tests: %0d", test_count);
      $display("Passed:      %0d", pass_count);
      $display("Failed:      %0d", fail_count);
      $display("========================================");
      
      if (fail_count == 0)
        $display("ALL TESTS PASSED!");
      else
        $display("SOME TESTS FAILED!");
      
      $finish;
    end

endmodule
