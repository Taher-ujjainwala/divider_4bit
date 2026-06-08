module tb_divider;
    // Inputs to the Divider
  reg [3:0] a, b; //dividend a  // Divisor b
    
    // Outputs from the Divider
    wire [3:0] q; // Quotient
    wire [3:0] r; // Remainder
    
    // Instantiate the Unit Under Test (UUT)
    divider_4bit uut ( .q(q), .r(r), .a(a), .b(b) );
    
    // Continuous monitoring for debugging
    initial begin
        $display(" Time | A (Dividend) | B (Divisor) | Q (Quotient) | R (Remainder) | Expected (Q, R)");
        $display("----------------------------------------------------------------------------------");
        $monitor("%4t |    %4d (%b)  |   %4d (%b)  |     %4d      |     %4d      |", $time, a, a, b, b, q, r);
    end
    
    // Test Vectors
    initial begin
        // Initialize inputs
        a = 4'd0; b = 4'd0; #10; // Avoid division by zero, though hardware may handle it oddly
        
        // --- Test Group 1: Standard Cases (R=0) ---
        a = 4'd15; b = 4'd5; #10; // 15 / 5 = Q=3, R=0
        a = 4'd8;  b = 4'd2; #10; // 8 / 2 = Q=4, R=0 (Should max out at Q=4) - Note max Q is 15
        a = 4'd12; b = 4'd4; #10; // 12 / 4 = Q=3, R=0

        // --- Test Group 2: Cases with Remainder (R>0) ---
        a = 4'd13; b = 4'd5; #10; // 13 / 5 = Q=2, R=3
        a = 4'd7;  b = 4'd3; #10; // 7 / 3 = Q=2, R=1
        a = 4'd10; b = 4'd7; #10; // 10 / 7 = Q=1, R=3
        
        // --- Test Group 3: Edge Cases ---
        a = 4'd1;  b = 4'd8; #10; // 1 / 8 = Q=0, R=1
        a = 4'd15; b = 4'd1; #10; // 15 / 1 = Q=15, R=0
        a = 4'd0;  b = 4'd5; #10; // 0 / 5 = Q=0, R=0
        a = 4'd15; b = 4'd15; #10; // 15 / 15 = Q=1, R=0
        
        $finish;
    end
endmodule