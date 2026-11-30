# tangnano20k-projects
Home projects on the Tang Nano 20k

# Tang Nano 20K Projects
 
A Verilog practice project on the Sipeed Tang Nano 20K: build a small CPU, an HDMI video generator, and memory-mapped I/O, then run a Pong-style game on them.
 
**Goal:** a playable game on HDMI, running on a CPU written from scratch.
**Target date:** Presidents Day, Monday February 15, 2027.
**Time budget:** about 5 to 6 hours per week (roughly 55 to 65 hours total).
 
## Hardware and Tools
 
| Item | Details |
|---|---|
| Board | Sipeed Tang Nano 20K |
| FPGA | Gowin GW2AR-18C (device `GW2AR-LV18QN88C8/I7`) |
| Synthesis / P&R | Gowin IDE, Education edition (no license needed) |
| Programming | Gowin Programmer (Sipeed's recommended build) |
| Simulation | Icarus Verilog + GTKWave |
| Reference model | Python |
 
## Repository Layout
 
```
tangnano20k-projects/
├── README.md
├── .gitignore
└── pong/
    ├── rtl/        Verilog sources
    ├── sim/        Self-checking testbenches
    ├── constr/     Pin constraints (.cst) and timing constraints (.sdc)
    ├── Makefile    Simulation targets
    └── *.gprj      Gowin project file
```
 
## Running the Simulations
 
From the `pong/` folder:
 
```
make sim      # compile and run all testbenches
make wave     # open the waveform in GTKWave
make clean
```
 
Without `make` (for example on Windows without WSL):
 
```
iverilog -g2012 -o sim.out rtl/blinky.v sim/tb_blinky.v
vvp sim.out
```
 
A passing run prints `ALL TESTS PASSED`.
 
## Building for the Board
 
1. Open the `.gprj` file in the Gowin IDE (Education edition).
2. Confirm the device is **GW2AR-18C** (GW2AR-LV18QN88C8/I7) and the top module is correct.
3. Run **Synthesize**, then **Place & Route**.
4. Program the `.fs` file from `impl/pnr/` using Gowin Programmer in SRAM mode, with the cable frequency at 2.5 MHz or lower.
Generated files in `impl/` are not committed.
 
## Schedule
 
| Week | Dates | Proj | Hours |
|---|---|---|---|
| 1 | Nov 29 to Dec 6 | Proj 0: Setup, blinky, simulation flow | 4 |
| 2 | Dec 7 to 13 | Proj 1a: UART TX/RX with self-checking testbenches | 6 |
| 3 | Dec 14 to 20 | Proj 1b: FIFO, UART loopback on hardware | 5 |
| 4 | Dec 21 to 27 | Proj 2a: CPU datapath (register file, ALU, decoder) | 4 |
| 5 | Dec 28 to Jan 3 | Proj 2b: Memory, control, first program running | 5 |
| 6 | Jan 4 to 10 | Proj 2c: Python reference model, trace diffing | 6 |
| 7 | Jan 11 to 17 | Proj 3a: Video timing, PLL, HDMI color bars | 6 |
| 8 | Jan 18 to 24 | Proj 3b: Paddle/ball renderer, clock domain crossing | 6 |
| 9 | Jan 25 to 31 | Proj 4a: Memory-mapped I/O bus, buttons, frame-sync flag | 6 |
| 10 | Feb 1 to 7 | Proj 4b: Pong in assembly, playable on hardware | 6 |
| 11 | Feb 8 to 15 | Proj 5: Polish, writeup, demo video, buffer | 5 |
 
Jan 31 is a soft deadline for having the CPU and video working independently, leaving two weeks for integration.
 
## Projs
 
### Proj 0: Setup, Blinky, Simulation Flow
- [ ] Create the Gowin project for GW2AR-18C and add the pin constraints
- [ ] Blink LEDs from the 27 MHz clock using a counter
- [ ] Set up Icarus Verilog and GTKWave, with a self-checking testbench
- [ ] Add a Makefile that runs all testbenches
**Checkoff:** the LEDs count in binary on the board, and `make sim` prints `ALL TESTS PASSED`.
 
### Proj 1: Serial and Building Blocks (1a and 1b)
- [ ] UART transmitter and receiver with a parameterized baud rate
- [ ] Synchronous FIFO
- [ ] Self-checking testbenches for each (back-to-back bytes, full/empty, framing errors)
- [ ] UART loopback on the board, verified with a serial terminal
**Checkoff:** typed characters echo back over USB serial.
 
### Proj 2: CPU Core (2a, 2b, and 2c)
- [ ] Define the instruction subset (RV32I subset: `ADD, SUB, AND, OR, ADDI, LW, SW, BEQ, BNE, JAL, LUI`)
- [ ] Register file, ALU, and decoder (single-cycle design)
- [ ] Instruction and data memory in block RAM, initialized from a file
- [ ] Python reference model, with its trace diffed against the RTL trace
- [ ] Test program (sum 1 to 10) running on the board
**Checkoff:** the RTL trace matches the reference model, and a program runs on hardware.
 
### Proj 3: Video Output (3a and 3b)
- [ ] Video timing generator (640x480 or 720x480)
- [ ] Pixel clock from the Gowin PLL
- [ ] HDMI/DVI output showing color bars
- [ ] Renderer for two paddles, a ball, and a score area from position registers
- [ ] Clock domain crossing from CPU-side registers to the pixel clock domain
**Checkoff:** a stable image on the monitor, with objects moved by editing registers.
 
### Proj 4: Integration and Game (4a and 4b)
- [ ] Memory-mapped I/O bus: buttons in, paddle/ball registers out, frame-sync flag, UART
- [ ] Button debouncing
- [ ] Pong in assembly (paddle, ball, collisions, score)
- [ ] Game paced at 60 Hz using the frame-sync flag
**Checkoff:** playable Pong on HDMI, running on the custom CPU.
 
### Proj 5: Polish and Writeup
- [ ] README, block diagram, and memory map
- [ ] One-page writeup: what broke, how it was debugged, what to change
- [ ] Short demo video
## Stretch Goals
- PWM sound (a beep on paddle hits, a score jingle)
- A second game (Snake or Breakout) on the same hardware
- Pipelined CPU (3 or 5 stages), compared against the single-cycle design
- UART bootloader for loading programs without re-synthesizing
## Notes and Known Issues
- Gowin enforces one I/O voltage per bank. The clock and LEDs share a bank on this board, so use `LVCMOS33` for both. Check each bank's voltage in the Sipeed schematic when adding new pins.
- The clock pin is not on a dedicated global clock input, so Place & Route warns that general routing is used for the clock. This is harmless for the slow Proj 0 design.
- Declare the 27 MHz clock in the `.sdc` file so timing reports are meaningful.
- Pin numbers in `constr/tang20k.cst` should be confirmed against Sipeed's Tang Nano 20K pinout.
## Self-Grading Rubric
 
| Item | Points |
|---|---|
| Testbenches self-check and pass | 30 |
| CPU matches the reference model | 25 |
| Stable video on hardware | 25 |
| Playable game | 15 |
| Writeup | 5 |
 
