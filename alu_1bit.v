module alu_1bit(
    input A, B, Cin,
    input [2:0] Sel,
    output reg Result,
    output reg Cout
);

wire and_out, or_out, nand_out, nor_out;
wire sum, carry;
wire B_inv;
wire sub_sum, sub_carry;

// Logic operations
assign and_out  = A & B;
assign or_out   = A | B;
assign nand_out = ~(A & B);
assign nor_out  = ~(A | B);

// Full Adder (ADD)
assign sum   = A ^ B ^ Cin;
assign carry = (A & B) | (B & Cin) | (A & Cin);

// Subtraction (A - B = A + ~B + 1)
assign B_inv = ~B;
assign sub_sum   = A ^ B_inv ^ 1;
assign sub_carry = (A & B_inv) | (B_inv & 1) | (A & 1);

always @(*) begin
    case(Sel)
        3'b000: begin
            Result = and_out;
            Cout = 0;
        end
        3'b001: begin
            Result = or_out;
            Cout = 0;
        end
        3'b010: begin
            Result = sum;
            Cout = carry;
        end
        3'b011: begin
            Result = sub_sum;
            Cout = sub_carry;
        end
        3'b100: begin
            Result = nand_out;
            Cout = 0;
        end
        3'b101: begin
            Result = nor_out;
            Cout = 0;
        end
        default: begin
            Result = 0;
            Cout = 0;
        end
    endcase
end

endmodule