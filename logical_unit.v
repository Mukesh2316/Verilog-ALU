`define op_or 5'h07
`define op_and 5'h08
`define op_nor 5'h09
`define op_nand 5'h0A
`define op_xor 5'h0B
`define op_xnor 5'h0C
`define op_not 5'h0D

module logical_unit #(parameter len=4)
(input [len-1:0] A,
input [len-1:0] B,
input [4:0] logic_code,
output reg [len-1:0] result
);

always @ (*)
begin
	result=0;
	case(logic_code)
		`op_or:result=A|B;
		`op_and:result=A&B;
		`op_nor:result=~(A|B);
		`op_nand:result=~(A&B);
		`op_xor:result=A^B;
		`op_xnor:result=~(A^B);
		`op_not:result=~A;
		default: result=0;
		
	endcase
end


endmodule
