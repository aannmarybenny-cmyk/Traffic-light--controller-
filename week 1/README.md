# Traffic-light-controller
#state list1. S_RESET
   - Road A Lights: RED
   - Road B Lights: RED
   - Outputs: A_G=0, A_Y=0, A_R=1 | B_G=0, B_Y=0, B_R=1
   - Transition: Go to S_A_GREEN after reset is released.

2. S_A_GREEN
   - Road A Lights: GREEN
   - Road B Lights: RED
   - Outputs: A_G=1, A_Y=0, A_R=0 | B_G=0, B_Y=0, B_R=1
   - Transition: Go to S_A_YELLOW after 30 clock cycles.

3. S_A_YELLOW
   - Road A Lights: YELLOW
   - Road B Lights: RED
   - Outputs: A_G=0, A_Y=1, A_R=0 | B_G=0, B_Y=0, B_R=1
   - Transition: Go to S_ALL_RED after 5 clock cycles.

4. S_ALL_RED
   - Road A Lights: RED
   - Road B Lights: RED
   - Outputs: A_G=0, A_Y=0, A_R=1 | B_G=0, B_Y=0, B_R=1
   - Transition: Go to S_B_GREEN after 2 clock cycles.

5. S_B_GREEN
   - Road A Lights: RED
   - Road B Lights: GREEN
   - Outputs: A_G=0, A_Y=0, A_R=1 | B_G=1, B_Y=0, B_R=0
   - Transition: Go to S_B_YELLOW after 30 clock cycles.

6. S_B_YELLOW
   - Road A Lights: RED
   - Road B Lights: YELLOW
   - Outputs: A_G=0, A_Y=0, A_R=1 | B_G=0, B_Y=1, B_R=0
   - Transition: Go to S_ALL_RED after 5 clock cycles.


   #state table

| Current State | Condition      | Next State | Road A | Road B |

| S_RESET       | Reset released | S_A_GREEN  | RED    | RED    |
| S_A_GREEN     | 30 clock cycles| S_A_YELLOW | GREEN  | RED    |
| S_A_YELLOW    | 5 clock cycles | S_ALL_RED  | YELLOW | RED    |
| S_ALL_RED     | 2 clock cycles | S_B_GREEN  | RED    | RED    |
| S_B_GREEN     | 30 clock cycles| S_B_YELLOW | RED    | GREEN  |
| S_B_YELLOW    | 5 clock cycles | S_ALL_RED  | RED    | YELLOW |



# FSM Type: Moore Machine
We chose a Moore machine for this design because the traffic light outputs depend solely on the current state. This ensures stable transitions and prevents unexpected light glitches.
