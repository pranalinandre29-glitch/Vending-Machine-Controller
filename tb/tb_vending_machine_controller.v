`timescale 1ns/1ps
// Self-checking testbench
module tb_vending_machine_controller;
    reg        clk = 0, rst = 1;
    reg  [1:0] in = 2'b00;
    wire       out;
    integer    errors = 0, tests = 0;

    vending_machine_controller dut (.clk(clk), .rst(rst), .in(in), .out(out));

    always #5 clk = ~clk;

    // Drive on the falling edge, check just after the rising edge
    task step(input [1:0] coin, input expected);
        begin
            @(negedge clk) in = coin;
            @(posedge clk) #1;
            tests = tests + 1;
            if (out !== expected) begin
                errors = errors + 1;
                $display("FAIL t=%0t in=%b out=%b expected=%b", $time, coin, out, expected);
            end else
                $display("PASS t=%0t in=%b out=%b", $time, coin, out);
        end
    endtask

    initial begin
        $dumpfile("vmc.vcd");
        $dumpvars(0, tb_vending_machine_controller);
        @(negedge clk) rst = 0;

        $display("5 + 10");     step(2'b01, 0); step(2'b10, 1); step(2'b00, 0);
        $display("10 + 5");     step(2'b10, 0); step(2'b01, 1); step(2'b00, 0);
        $display("10 + 10");    step(2'b10, 0); step(2'b10, 1); step(2'b00, 0);
        $display("5 + 5 + 5");  step(2'b01, 0); step(2'b01, 0); step(2'b01, 1); step(2'b00, 0);
        $display("5 + 5 + 10"); step(2'b01, 0); step(2'b01, 0); step(2'b10, 1); step(2'b00, 0);
        $display("idle and invalid input keep the balance");
        step(2'b01, 0); step(2'b00, 0); step(2'b11, 0); step(2'b10, 1); step(2'b00, 0);
        $display("reset clears the balance");
        step(2'b10, 0);
        @(negedge clk) begin in = 2'b00; rst = 1; end
        @(negedge clk) rst = 0;
        step(2'b01, 0); step(2'b10, 1); step(2'b00, 0);

        $display("%0d checks, %0d errors", tests, errors);
        $finish;
    end
endmodule
