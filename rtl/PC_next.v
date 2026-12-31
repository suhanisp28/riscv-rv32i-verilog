// Next address calculation
module PC_next (input  [31:0] PC, input  [31:0] instr, input  [31:0] x1,    input  [31:0] x2, input  [31:0] imm, output [31:0] PC_next);

    wire branch = (instr[6:0] == 7'b1100011); // B type
    wire jal    = (instr[6:0] == 7'b1101111); // J type
    wire jalr   = (instr[6:0] == 7'b1100111); // I type jump

    // branch condition, selected by funct3
    wire taken = (instr[14:12] == 3'b000) ? (x1 == x2) :  // beq
                 (instr[14:12] == 3'b001) ? (x1 != x2) :  // bne
                 (instr[14:12] == 3'b100) ? ($signed(x1) <  $signed(x2)) : // blt
                 (instr[14:12] == 3'b101) ? ($signed(x1) >= $signed(x2)) : // bge
                 (instr[14:12] == 3'b110) ? (x1 <  x2) : // bltu
                 (instr[14:12] == 3'b111) ? (x1 >= x2) : // bgeu
                 1'b0;

    wire [31:0] jalr_sum = x1 + imm;

    assign PC_next = jalr? {jalr_sum[31:1], 1'b0} :(jal || (branch && taken))? PC + imm :PC + 32'd4;
  
endmodule
