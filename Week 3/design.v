
module traffic_light_controller (
    input clk,
    input reset,
    input ped_button,

    output reg A_R, A_Y, A_G,
    output reg B_R, B_Y, B_G,
    output reg WALK
);

    // Timing parameters
    parameter GREEN_TIME = 3;
    parameter YELLOW_TIME = 2;
    parameter RED_TIME = 2;
    parameter PED_WALK_TIME = 5;

    // State definitions
    parameter S_A_GREEN   = 3'b000;
    parameter S_A_YELLOW  = 3'b001;
    parameter S_ALL_RED_1 = 3'b010;
    parameter S_B_GREEN   = 3'b011;
    parameter S_B_YELLOW  = 3'b100;
    parameter S_ALL_RED_2 = 3'b101;
    parameter S_PED_WALK  = 3'b110;

    // Registers
    reg [2:0] state, next_state;
    reg [31:0] count;
    reg [31:0] duration;

    // Pedestrian synchronizer
    reg ped_sync1;
    reg ped_sync2;
    reg ped_sync2_d;

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            ped_sync1 <= 0;
            ped_sync2 <= 0;
            ped_sync2_d <= 0;
        end
        else begin
            ped_sync1 <= ped_button;
            ped_sync2 <= ped_sync1;
            ped_sync2_d <= ped_sync2;
        end
    end

    // Detect a new button press
    wire ped_press;
    assign ped_press = ped_sync2 & ~ped_sync2_d;

    // Pedestrian request latch
    reg ped_request;

    always @(posedge clk or posedge reset) begin
        if (reset)
            ped_request <= 0;
        else if (state == S_PED_WALK &&
                 count >= duration - 1)
            ped_request <= 0;
        else if (ped_press && state != S_PED_WALK)
            ped_request <= 1;
    end

    // Select duration
    always @(*) begin
        case (state)
            S_A_GREEN, S_B_GREEN:
                duration = GREEN_TIME;

            S_A_YELLOW, S_B_YELLOW:
                duration = YELLOW_TIME;

            S_ALL_RED_1, S_ALL_RED_2:
                duration = RED_TIME;

            S_PED_WALK:
                duration = PED_WALK_TIME;

            default:
                duration = GREEN_TIME;
        endcase
    end

    // State register
    always @(posedge clk or posedge reset) begin
        if (reset)
            state <= S_A_GREEN;
        else
            state <= next_state;
    end

    // Counter
    always @(posedge clk or posedge reset) begin
        if (reset)
            count <= 0;
        else if (count >= duration - 1)
            count <= 0;
        else
            count <= count + 1;
    end

    // Next-state logic
    always @(*) begin
        next_state = state;

        if (count >= duration - 1) begin
            case (state)

                S_A_GREEN:
                    next_state = S_A_YELLOW;

                S_A_YELLOW:
                    next_state = S_ALL_RED_1;

                S_ALL_RED_1:
                    next_state = S_B_GREEN;

                S_B_GREEN:
                    next_state = S_B_YELLOW;

                S_B_YELLOW:
                    next_state = S_ALL_RED_2;

                S_ALL_RED_2: begin
                    if (ped_request)
                        next_state = S_PED_WALK;
                    else
                        next_state = S_A_GREEN;
                end

                S_PED_WALK:
                    next_state = S_A_GREEN;

                default:
                    next_state = S_A_GREEN;

            endcase
        end
    end

    // Output logic (Moore FSM)
    always @(*) begin

        A_R = 0;
        A_Y = 0;
        A_G = 0;

        B_R = 0;
        B_Y = 0;
        B_G = 0;

        WALK = 0;

        case (state)

            S_A_GREEN: begin
                A_G = 1;
                B_R = 1;
            end

            S_A_YELLOW: begin
                A_Y = 1;
                B_R = 1;
            end

            S_ALL_RED_1, S_ALL_RED_2: begin
                A_R = 1;
                B_R = 1;
            end

            S_B_GREEN: begin
                A_R = 1;
                B_G = 1;
            end

            S_B_YELLOW: begin
                A_R = 1;
                B_Y = 1;
            end

            S_PED_WALK: begin
                A_R = 1;
                B_R = 1;
                WALK = 1;
            end

            default: begin
                A_R = 1;
                B_R = 1;
            end

        endcase
    end

endmodule

