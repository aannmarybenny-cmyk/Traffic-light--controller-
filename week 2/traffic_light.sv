module traffic_light_controller (
    input clk,
    input reset,

    output reg A_R, A_Y, A_G,
    output reg B_R, B_Y, B_G
);

    // Timing parameters
    parameter GREEN_TIME = 30;
    parameter YELLOW_TIME = 5;
    parameter RED_TIME = 2;

    // State definitions
    parameter S_A_GREEN   = 3'b000;
    parameter S_A_YELLOW  = 3'b001;
    parameter S_ALL_RED_1 = 3'b010;
    parameter S_B_GREEN   = 3'b011;
    parameter S_B_YELLOW  = 3'b100;
    parameter S_ALL_RED_2 = 3'b101;

    reg [2:0] state, next_state;
    reg [31:0] count;

    // Select the duration
    reg [31:0] duration;

    always @(*) begin
        case (state)
            S_A_GREEN, S_B_GREEN:
                duration = GREEN_TIME;

            S_A_YELLOW, S_B_YELLOW:
                duration = YELLOW_TIME;

            S_ALL_RED_1, S_ALL_RED_2:
                duration = RED_TIME;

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
                S_A_GREEN:   next_state = S_A_YELLOW;
                S_A_YELLOW:  next_state = S_ALL_RED_1;
                S_ALL_RED_1: next_state = S_B_GREEN;
                S_B_GREEN:   next_state = S_B_YELLOW;
                S_B_YELLOW:  next_state = S_ALL_RED_2;
                S_ALL_RED_2: next_state = S_A_GREEN;
                default:     next_state = S_A_GREEN;
            endcase
        end
    end

    // Output logic (Moore machine)
    always @(*) begin
        A_R = 0; A_Y = 0; A_G = 0;
        B_R = 0; B_Y = 0; B_G = 0;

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

            default: begin
                A_R = 1;
                B_R = 1;
            end
        endcase
    end

endmodule
