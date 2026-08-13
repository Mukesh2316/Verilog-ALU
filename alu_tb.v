



`timescale 1ns/1ps

module alu_tb;

    parameter len = 4;

    reg [len-1:0] A;
    reg [len-1:0] B;
    reg [4:0] op_code;
    reg carry_in;

    wire flag_carry;
    wire flag_overflow;
    wire flag_zero;
    wire flag_sign;
    wire flag_eq;
    wire flag_lt;
    wire flag_gt;
    wire [len-1:0] result;

    alu #(.len(len)) DUT (
        .A(A),
        .B(B),
        .op_code(op_code),
        .carry_in(carry_in),
        .flag_carry(flag_carry),
        .flag_overflow(flag_overflow),
        .flag_zero(flag_zero),
        .flag_sign(flag_sign),
        .flag_eq(flag_eq),
        .flag_lt(flag_lt),
        .flag_gt(flag_gt),
        .result(result)
    );

    initial 
		begin
			$monitor("Time=%0t | A=%b B=%b Op=%h Cin=%b | Result=%b | C=%b O=%b Z=%b S=%b EQ=%b LT=%b GT=%b",
                 $time, A, B, op_code, carry_in,
                 result, flag_carry, flag_overflow,
                 flag_zero, flag_sign,
                 flag_eq, flag_lt, flag_gt);

    //arithmetic operations

        A = 4'b0011;
        B = 4'b0010;
        carry_in = 0;

        // ADD
        op_code = 5'h00;
        #10;

        // SUB
        op_code = 5'h01;
        #10;

        // ADD WITH CARRY
        carry_in = 1;
        op_code = 5'h02;
        #10;

        // INC
        op_code = 5'h03;
        #10;

        // DEC
        op_code = 5'h04;
        #10;

        // 1's complement
        op_code = 5'h05;
        #10;

        // 2's complement
        op_code = 5'h06;
        #10;


    //logical operations

        A = 4'b1010;
        B = 4'b1100;
        carry_in = 0;

        // OR
        op_code = 5'h07;
        #10;

        // AND
        op_code = 5'h08;
        #10;

        // NOR
        op_code = 5'h09;
        #10;

        // NAND
        op_code = 5'h0A;
        #10;

        // XOR
        op_code = 5'h0B;
        #10;

        // XNOR
        op_code = 5'h0C;
        #10;

        // NOT
        op_code = 5'h0D;
        #10;


    //compartor operations

        // Unsigned comparison
        A = 4'b1000;
        B = 4'b0011;
        op_code = 5'h0E;
        #10;

        // Signed comparison
        A = 4'b1111;       // -1
        B = 4'b0010;       // +2
        op_code = 5'h0F;
        #10;


    //shift operations

        A = 4'b0011;
        B = 4'b0001;

        // Left shift
        op_code = 5'h10;
        #10;

        // Right shift
        op_code = 5'h11;
        #10;


    //rotate operations

        A = 4'b1001;
        B = 4'b0001;

        // Rotate left
        op_code = 5'h12;
        #10;

        // Rotate right
        op_code = 5'h13;
        #10;


    //edge cases
      
        // Maximum value + 1
        A = 4'b1111;
        B = 4'b0001;
        carry_in = 0;
        op_code = 5'h00;
        #10;

        // Zero result
        A = 4'b0000;
        B = 4'b0000;
        op_code = 5'h00;
        #10;

        // 0 - 1
        A = 4'b0000;
        B = 4'b0001;
        op_code = 5'h01;
        #10;


        $finish;

		end

endmodule