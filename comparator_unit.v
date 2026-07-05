`define op_unsigned  5'h0E
`define op_signed  5'h0F

module comparator_unit #(parameter len=4)
(input [len-1:0] A,
input [len-1:0] B,
input [4:0] comp_code,
output reg eq,
output reg lt,
output reg gt
);

always @ (*)
begin
	{eq,lt,gt}=3'b000;
	case(comp_code)
	`op_unsigned:begin
					if(A>B)
					gt=1;
					else if(A==B)
					eq=1;
					else
					lt=1;
				end
	`op_signed:begin
					if($signed(A)>$signed(B))
					gt=1;
					else if($signed(A)==$signed(B))
					eq=1;
					else
					lt=1;
				end
	default:{eq,lt,gt}=3'b000;
	endcase
		
end
	
endmodule