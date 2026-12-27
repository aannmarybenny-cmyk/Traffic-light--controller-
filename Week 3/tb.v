
module testbench;

    reg clk;
    reg reset;
    reg ped_button;

    wire A_R, A_Y, A_G;
    wire B_R, B_Y, B_G;
    wire WALK;

    // Controller
    traffic_light_controller #(
        .GREEN_TIME(3),
        .YELLOW_TIME(2),
        .RED_TIME(2),
        .PED_WALK_TIME(5)
    ) dut (
        .clk(clk),
        .reset(reset),
        .ped_button(ped_button),
        .A_R(A_R), .A_Y(A_Y), .A_G(A_G),
        .B_R(B_R), .B_Y(B_Y), .B_G(B_G),
        .WALK(WALK)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // Safety checker
    always @(negedge clk) begin
        if (!reset) begin

            // Both roads must not be green
            if (A_G && B_G) begin
                $display("ERROR: Both roads GREEN!");
                $stop;
            end

            // WALK requires both roads RED
            if (WALK && (!A_R || !B_R)) begin
                $display("ERROR: Unsafe WALK signal!");
                $stop;
            end

            // WALK cannot overlap vehicle green/yellow
            if (WALK && (A_G || A_Y || B_G || B_Y)) begin
                $display("ERROR: WALK conflicts with traffic!");
                $stop;
            end

        end
    end

    // Test scenarios
    initial begin

        $dumpfile("dump.vcd");
        $dumpvars(0, testbench);

        reset = 1;
        ped_button = 0;

        #12;
        reset = 0;

        // Test 1: Press during Road A green
        #10;
        ped_button = 1;
        #10;
        ped_button = 0;

        // Test 2: Press during Road B green
        #100;
        ped_button = 1;
        #10;
        ped_button = 0;

        // Test 3: Hold the button
        #30;
        ped_button = 1;
        #50;
        ped_button = 0;

        // Test 4: Multiple separate presses
        #20;
        ped_button = 1;
        #10;
        ped_button = 0;
        #20;
        ped_button = 1;
        #10;
        ped_button = 0;

        #150;

        $display("All tests completed.");
        $finish;

    end

    // Monitor
    initial begin
        $monitor(
            "Time=%0t | Button=%b | A: R=%b Y=%b G=%b | B: R=%b Y=%b G=%b | WALK=%b",
            $time, ped_button,
            A_R, A_Y, A_G,
            B_R, B_Y, B_G,
            WALK
        );
    end

endmodule
