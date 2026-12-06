`timescale 1ns / 1ps

module NAND_tb( );

    logic a,b,out;

    NAND_wrapper dut (
        .A(a),
        .B(b),
        .O(out)
    );
    
    initial $monitor("A = %d, B = %d, O = %d\n", a, b, out);
    
    initial begin
        a = 0; b = 0;
        #10;
        a = 1; b = 0;
        #10;
        a = 1; b = 1;
    end

endmodule
