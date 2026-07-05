`define op_left_shift 5'h10
`define op_right_shift 5'h11
//shift A by B positions

module shift_unit #(parameter len=4)
(input [len-1:0] A,
input [len-1:0] B,
input [4:0] shift_code,
output reg [len-1:0] result
);

always @(*)
begin
	result=0;
	if(shift_code==`op_left_shift)
		result=A<<B;
	else if(shift_code==`op_right_shift)
		result=A>>B;
	else
		result=0;
end

endmodule