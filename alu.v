module alu #(parameter len=4)
(input [len-1:0] A,
input [len-1:0] B,
input [4:0] op_code,
input carry_in,
output reg flag_carry,
output reg flag_overflow,
output reg flag_zero,
output reg flag_sign,
output reg flag_eq,
output reg flag_lt,
output reg flag_gt,
output reg [len-1:0] result
);

wire [len-1:0] arth_result;
wire [len-1:0] logic_result;
wire [len-1:0] shift_result;
wire [len-1:0] rotate_result;
wire carry;
wire overflow;
wire eq;
wire lt;
wire gt;

arithmetic_unit #(.len(len)) Arth
(.A(A),
.B(B),
.arth_code(op_code),
.carry_in(carry_in),
.result(arth_result),
.carry(carry),
.overflow(overflow));

logical_unit #(.len(len)) Logic
(.A(A),
.B(B),
.logic_code(op_code),
.result(logic_result)
);

comparator_unit #(.len(len)) Comp
(.A(A),
.B(B),
.comp_code(op_code),
.eq(eq),
.lt(lt),
.gt(gt)
);

shift_unit #(.len(len)) Shift
(.A(A),
.B(B),
.shift_code(op_code),
.result(shift_result)
);

rotate_unit #(.len(len)) Rotate
(.A(A),
.B(B),
.rotate_code(op_code),
.result(rotate_result)
);

//MUX for result
always @ (*)
begin
	if(op_code<=5'h06)
		result=arth_result;
	else if(op_code>=5'h07 && op_code<=5'h0D)
		result=logic_result;
	else if(op_code==5'h0E || op_code==5'h0F)
		result=0;									//comparision operator has no result, only flags.
	else if(op_code==5'h10 || op_code==5'h11)
		result=shift_result;
	else if(op_code==5'h12 || op_code==5'h13)
		result=rotate_result;
	else
		result=0;
end




//flag registers
always @ (*)
begin
	flag_zero=0;
    flag_sign=0;
    flag_carry=0;
    flag_overflow=0;
    flag_eq=0;
    flag_lt=0;
    flag_gt=0;


	if((op_code<=5'h0D)||(op_code>=5'h10 && op_code<=5'h13)) // if we perform any opertion other than comparision
		begin
			flag_zero=(result==0);
			flag_sign=(result[len-1]==1);
		end
	else if(op_code==5'h0E || op_code==5'h0F)		//if we perform comparision or input an invalid op_code
		begin
			{flag_eq,flag_gt,flag_lt}={eq,gt,lt};
		end
			
			
	if(op_code<=5'h06) //if we perform any opertion other than arithmetic calculations
		begin
			{flag_carry,flag_overflow}={carry,overflow};
		end

		
end

endmodule


