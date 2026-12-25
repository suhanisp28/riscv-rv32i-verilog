// Instruction memory + instruction fetch
module IF (input [31:0] addr, output [31:0] instr);
    wire [7:0] mem [0:31];   

    // R: add x5, x3, x2    -> 0x002182B3
    assign mem[0]  = 8'hB3; 
    assign mem[1]  = 8'h82; 
    assign mem[2]  = 8'h21; 
    assign mem[3]  = 8'h00;

  
    // R: srl x6, x3, x2    -> 0x0021D333
    assign mem[4]  = 8'h33;
    assign mem[5]  = 8'hD3;
    assign mem[6]  = 8'h21; 
    assign mem[7]  = 8'h00;

  
    // R: sub x7, x6, x5    -> 0x405303B3
    assign mem[8]  = 8'hB3; 
    assign mem[9]  = 8'h03; 
    assign mem[10] = 8'h53; 
    assign mem[11] = 8'h40;

  
    // I: addi x15, x1, -50 -> 0xFCE08793
    assign mem[12] = 8'h93; 
    assign mem[13] = 8'h87; 
    assign mem[14] = 8'hE0; 
    assign mem[15] = 8'hFC;

  
    // S: sw x5, 8(x2)      -> 0x00512423
    assign mem[16] = 8'h23; 
    assign mem[17] = 8'h24; 
    assign mem[18] = 8'h51; 
    assign mem[19] = 8'h00;

  
    // B: beq x5, x6, +8    -> 0x00628463
    assign mem[20] = 8'h63; 
    assign mem[21] = 8'h84; 
    assign mem[22] = 8'h62; 
    assign mem[23] = 8'h00;

  
    // U: lui x8, 0x12345   -> 0x12345437
    assign mem[24] = 8'h37; 
    assign mem[25] = 8'h54; 
    assign mem[26] = 8'h34; 
    assign mem[27] = 8'h12;

  
    // J: jal x1, -28       -> 0xFE5FF0EF  
    assign mem[28] = 8'hEF; 
    assign mem[29] = 8'hF0; 
    assign mem[30] = 8'h5F; 
    assign mem[31] = 8'hFE;

    assign instr = {mem[addr + 2'b11], mem[addr + 2'b10], mem[addr + 2'b01], mem[addr]};
endmodule
