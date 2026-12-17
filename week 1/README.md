# Traffic-light-controller
## States and Transitions
- **S_A_GREEN**: Road A has green, Road B has red.
- **S_A_YELLOW**: Road A has yellow, Road B has red.
- **S_ALL_RED_1**: Transition state, both roads red.
- **S_B_GREEN**: Road A has red, Road B has green.
- **S_B_YELLOW**: Road A has red, Road B has yellow.
- **S_ALL_RED_2**: Transition state, both roads red.

   ##state table
| Current State | Road A | Road B | Timer (Clock Cycles) | Next State |
|---|---|---|---:|---|
| S_RESET | RED | RED | Reset released | S_A_GREEN |
| S_A_GREEN | GREEN | RED | 30 | S_A_YELLOW |
| S_A_YELLOW | YELLOW | RED | 5 | S_ALL_RED |
| S_ALL_RED | RED | RED | 2 | S_B_GREEN |
| S_B_GREEN | RED | GREEN | 30 | S_B_YELLOW |
| S_B_YELLOW | RED | YELLOW | 5 | S_ALL_RED |



# FSM Type: Moore Machine
We chose a Moore machine for this design because the traffic light outputs depend solely on the current state. This ensures stable transitions and prevents unexpected light glitches.
