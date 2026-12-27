# Week 3 – Pedestrian Traffic Light Controller

## Project Overview
This project extends the existing two-road Traffic Light Controller by adding a pedestrian crossing feature. A pedestrian can press a button to request a WALK signal. The controller stores the request and activates the pedestrian phase when it is safe to do so.

## Objectives
- Add a pedestrian button input.
- Synchronize the asynchronous button input using a two-stage synchronizer.
- Latch the pedestrian request until it is serviced.
- Add a pedestrian WALK state to the FSM.
- Test button presses at different times and continuous button holding.
- Ensure that unsafe traffic and pedestrian signal combinations never occur.

## Tools Used
- Verilog HDL
- EDA Playground
- Icarus Verilog
- EPWave

## FSM States
The controller uses seven states:

1. S_A_GREEN
2. S_A_YELLOW
3. S_ALL_RED_1
4. S_B_GREEN
5. S_B_YELLOW
6. S_ALL_RED_2
7. S_PED_WALK

The pedestrian WALK phase is activated only after both roads have reached the all-red condition.

## Implementation
### 1. Input Synchronization
A two-stage flip-flop synchronizer is used to synchronize the pedestrian button input with the system clock.

### 2. Request Latching
A request latch stores the pedestrian request until the controller services it.

### 3. Pedestrian WALK Phase
A new FSM state, S_PED_WALK, is added. During this state, both road signals remain RED and the pedestrian WALK output becomes active.

### 4. Button Press Detection
Rising-edge detection identifies a new button press. A continuously held button does not generate repeated requests.

## Test Scenarios
- Pedestrian button pressed during Road A GREEN.
- Pedestrian button pressed during Road B GREEN.
- Button pressed during a yellow phase.
- Button held continuously.
- Multiple separate button presses.

## Safety Verification
The testbench checks the following conditions:

- Both roads must never be GREEN simultaneously.
- Pedestrian WALK must only be active when both roads are RED.
- WALK must never overlap with vehicle GREEN or YELLOW signals.

## Files
- `design.sv` – Traffic light controller RTL design.
- `testbench.sv` – Testbench containing pedestrian button scenarios and safety checks.
- `dump.vcd` – Generated simulation waveform data.
- `waveform.png` – Waveform screenshot.

## Learning Outcomes
- Understood input synchronization.
- Learned request latching and edge detection.
- Extended a finite state machine with a new state.
- Practised Verilog testbench development.
- Learned to verify signal safety using simulation.

## Conclusion
The
