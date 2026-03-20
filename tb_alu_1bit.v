module tb_alu_1bit;

reg A, B, Cin;
reg [2:0] Sel;
wire Result, Cout;

// Instantiate ALU
 alu_1bit uut (
    .A(A),
    .B(B),
    .Cin(Cin),
    .Sel(Sel),
    .Result(Result),
    .Cout(Cout)
);

initial begin
    $dumpfile("alu_1bit.vcd");
    $dumpvars(0, tb_alu_1bit);

    // Initialize
    A = 0; B = 0; Cin = 0;

    // AND
    Sel = 3'b000; #10;

    // OR
    Sel = 3'b001; #10;

    // ADD
    Sel = 3'b010; #10;

    // SUB
    Sel = 3'b011; #10;

    // NAND
    Sel = 3'b100; #10;

    // NOR
    Sel = 3'b101; #10;

    // Change inputs
    A = 0; B = 1; Cin = 0;

    Sel = 3'b000; #10;
    Sel = 3'b001; #10;
    Sel = 3'b010; #10;
    Sel = 3'b011; #10;
    Sel = 3'b100; #10;
    Sel = 3'b101; #10;

    A = 1; B = 0; Cin = 1;

    Sel = 3'b000; #10;
    Sel = 3'b001; #10;
    Sel = 3'b010; #10;
    Sel = 3'b011; #10;
    Sel = 3'b100; #10;
    Sel = 3'b101; #10;

    A = 1; B = 1; Cin = 1;

    Sel = 3'b000; #10;
    Sel = 3'b001; #10;
    Sel = 3'b010; #10;
    Sel = 3'b011; #10;
    Sel = 3'b100; #10;
    Sel = 3'b101; #10;

    $finish;
end

endmodule