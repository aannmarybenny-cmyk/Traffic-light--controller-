##testbench.sv
module testbench;
  
  initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0, testbench);
end

    reg clk;
    reg reset;

    wire A_R, A_Y, A_G;
    wire B_R, B_Y, B_G;

    traffic_light_controller #(
        .GREEN_TIME(3),
        .YELLOW_TIME(2),
        .RED_TIME(2)
    ) dut (
        .clk(clk),
        .reset(reset),
        .A_R(A_R), .A_Y(A_Y), .A_G(A_G),
        .B_R(B_R), .B_Y(B_Y), .B_G(B_G)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // Reset and simulation
    initial begin
        reset = 1;
        #12;
        reset = 0;

        #160;
        $finish;
    end

    // Display outputs
    initial begin
        $monitor("Time=%0t | A: R=%b Y=%b G=%b | B: R=%b Y=%b G=%b",
                 $time, A_R, A_Y, A_G, B_R, B_Y, B_G);
    end

endmodule
