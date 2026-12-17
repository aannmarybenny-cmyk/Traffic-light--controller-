# Traffic-light-controller
## States and Transitions
- **S_A_GREEN**: Road A has green, Road B has red.
- **S_A_YELLOW**: Road A has yellow, Road B has red.
- **S_ALL_RED_1**: Transition state, both roads red.
- **S_B_GREEN**: Road A has red, Road B has green.
- **S_B_YELLOW**: Road A has red, Road B has yellow.
- **S_ALL_RED_2**: Transition state, both roads red.

 ## State Table (Moore Machine)

1. State: S_A_GREEN
   - Road A Light: GREEN
   - Road B Light: RED
   - Next State: S_A_YELLOW (when timer expires)

2. State: S_A_YELLOW
   - Road A Light: YELLOW
   - Road B Light: RED
   - Next State: S_ALL_RED_1 (when timer expires)

3. State: S_ALL_RED_1
   - Road A Light: RED
   - Road B Light: RED
   - Next State: S_B_GREEN (when timer expires)

4. State: S_B_GREEN
   - Road A Light: RED
   - Road B Light: GREEN
   - Next State: S_B_YELLOW (when timer expires)

5. State: S_B_YELLOW
   - Road A Light: RED
   - Road B Light: YELLOW
   - Next State: S_ALL_RED_2 (when timer expires)

6. State: S_ALL_RED_2
   - Road A Light: RED
   - Road B Light: RED
   - Next State: S_A_GREEN (when timer expires)

# FSM Type: Moore Machine
We chose a Moore machine for this design because the traffic light outputs depend solely on the current state. This ensures stable transitions and prevents unexpected light glitches.
