// Code your design here
//main module 
module divider ( output [3:0] q, output [3:0] r, input [3:0] a,b );
  wire faltu;
  wire [2:0] mw1,mw2,mw3;
  wire [3:0] b_2s,a1,a2,a3,a4;
  wire [3:0] f1w,f2w,f3w,f4w,ctr, mw4;
  
  assign a1 = {3'b000, a[3]} ;
  assign a2 = {mw1[2:0], a[2]} ;
  assign a3 = {mw2[2:0], a[1]} ;
  assign a4 = {mw3[2:0], a[0]} ;
  
  // Generate two's complement of b
  full_adder_4bit f0 (.a(~b), .b(4'b0000), .cin(1'b1), .sum(b_2s), .cout(faltu) );
  
  // Stage 1
  full_adder_4bit f1 ( .a(a1 ), .b(b_2s), .cin(1'b0), .sum(f1w[3:0]), .cout(ctr[3]) );
  
  mux m1_1 ( .out(mw1[0]), .i1(f1w[0]), .i0(a1[0]), .sel(ctr[3]) );
  mux m1_2 ( .out(mw1[1]), .i1(f1w[1]), .i0(a1[1]), .sel(ctr[3]) );
  mux m1_3 ( .out(mw1[2]), .i1(f1w[2]), .i0(a1[2]), .sel(ctr[3]) ); 
  
  // Stage 2
  full_adder_4bit f2 ( .a( a2), .b(b_2s), .cin(1'b0), .sum(f2w[3:0]), .cout(ctr[2]) );
  
  mux m2_1 ( .out(mw2[0]), .i1(f2w[0]), .i0(a2[0]), .sel(ctr[2]) );
  mux m2_2 ( .out(mw2[1]), .i1(f2w[1]), .i0(a2[1]), .sel(ctr[2]) );
  mux m2_3 ( .out(mw2[2]), .i1(f2w[2]), .i0(a2[2]), .sel(ctr[2]) );
  
  // Stage 3
  full_adder_4bit f3 ( .a(a3), .b(b_2s), .cin(1'b0), .sum(f3w[3:0]), .cout(ctr[1]) );
  
  mux m3_1 ( .out(mw3[0]), .i1(f3w[0]), .i0(a3[0]), .sel(ctr[1]) );
  mux m3_2 ( .out(mw3[1]), .i1(f3w[1]), .i0(a3[1]), .sel(ctr[1]) );
  mux m3_3 ( .out(mw3[2]), .i1(f3w[2]), .i0(a3[2]), .sel(ctr[1]) );
  
  // Stage 4
  full_adder_4bit f4 ( .a(a4), .b(b_2s), .cin(1'b0), .sum(f4w[3:0]), .cout(ctr[0]) );
 
  mux m4_1 (.out(mw4[0]), .i1(f4w[0]), .i0(a4[0]), .sel(ctr[0]) );
  mux m4_2 (.out(mw4[1]), .i1(f4w[1]), .i0(a4[1]), .sel(ctr[0]) );
  mux m4_3 (.out(mw4[2]), .i1(f4w[2]), .i0(a4[2]), .sel(ctr[0]) );
  mux m4_4 (.out(mw4[3]), .i1(f4w[3]), .i0(a4[3]), .sel(ctr[0]) );
                                                                           
  assign r = mw4[3:0] ;
  assign q = ctr[3:0];
endmodule

// Supporting modules (assumed to be defined elsewhere)
