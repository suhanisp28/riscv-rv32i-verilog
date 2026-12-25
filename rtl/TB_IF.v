module TB_IF;
    reg  [31:0] addr;
    wire [31:0] instr;
    integer errors = 0;

  //instantiation  
  IF dut (.addr(addr), .instr(instr));

    //check expected vs instr
    task check(input [31:0] a, input [31:0] exp);
        begin
            addr = a;
            #10;
            if (instr === exp)
                $display("PASS: addr=%0d instr=%h", addr, instr);
            else begin
                $display("FAIL: addr=%0d instr=%h exp=%h", addr, instr, exp);
                errors = errors + 1;
            end
        end
    endtask

    initial begin
        check(32'd0,  32'h002182B3); // add
        check(32'd4,  32'h0021D333); // srl
        check(32'd8,  32'h405303B3); // sub
        check(32'd12, 32'hFCE08793); // addi
        check(32'd16, 32'h00512423); // sw
        check(32'd20, 32'h00628463); // beq
        check(32'd24, 32'h12345437); // lui
        check(32'd28, 32'hFE5FF0EF); // jal

        if (errors == 0) $display("ALL TESTS PASSED");
        else             $display("%0d TEST(S) FAILED", errors);
        $finish;
    end
endmodule
