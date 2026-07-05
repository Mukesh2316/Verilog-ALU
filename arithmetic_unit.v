`define op_add 5'h00
`define op_sub 5'h01
`define op_addcarry 5'h02
`define op_inc 5'h03
`define op_dec 5'h04
`define op_onescomp 5'h05
`define op_twoscomp 5'h06

module arithmetic_unit #(parameter len=4)
(input [len-1:0] A,
input [len-1:0] B,
input [4:0] arth_code,
input carry_in,
output reg [len-1:0] result,
output reg carry,
output reg overflow);

always @ (*)
begin
    result=0;
	carry=0;
	overflow=0;
	case(arth_code)
		`op_add:begin
			   {carry,result}=A+B;
			   overflow=(~A[len-1]&~B[len-1]&result[len-1])|(A[len-1]&B[len-1]&~result[len-1]);
			   end
		`op_sub:begin
			   {carry,result}=A-B;
			   overflow=(A[len-1]&~B[len-1]&~result[len-1])|(~A[len-1]&B[len-1]&result[len-1]);
			   end
		`op_addcarry:begin
				    {carry,result}=A+B+carry_in;
					overflow=(~A[len-1]&~B[len-1]&result[len-1])|(A[len-1]&B[len-1]&~result[len-1]);
				    end
		`op_inc:begin
			   {carry,result}=A+1'b1;
			   overflow=(~A[len-1]&result[len-1]);
			   end
		`op_dec:begin
			   {carry,result}=A-1'b1;
			   overflow=(A[len-1]&~result[len-1]);
			   end
		`op_onescomp:begin
					result=~A;
					carry=0;
					overflow=0;
					end
		`op_twoscomp:begin
					{carry,result}=~A+1'b1;
					if(A[len-1]==1'b1 && A[len-2:0]==0)
						overflow=1;
					else
						overflow=0;
					end
		default:begin
				result=0;
				carry=0;
				overflow=0;
				end
	endcase	
end

endmodule