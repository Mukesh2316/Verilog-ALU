`define op_left_rotate 5'h12
`define op_right_rotate 5'h13
//rotates A by B positions

module rotate_unit #(parameter len=4)
(input [len-1:0] A,
input [len-1:0] B,
input [4:0] rotate_code,
output reg [len-1:0] result
);
integer i;
integer j;
reg temp;

always @ (*)
begin
	result=A;
	case(rotate_code)
		`op_left_rotate:begin
							for(i=0;i<B;i=i+1)
								begin
								temp=result[len-1];
									for(j=len-1;j>0;j=j-1)
										begin
										result[j]=result[j-1];
										end
									result[0]=temp;
								end
						end
		`op_right_rotate:begin
							for(i=0;i<B;i=i+1)
								begin
								temp=result[0];
									for(j=0;j<len-1;j=j+1)
										begin
											result[j]=result[j+1];
										end
									result[len-1]=temp;	
								end
						 end
		default: result=0;
	endcase
end

endmodule