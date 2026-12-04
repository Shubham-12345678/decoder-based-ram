# Decoder-Based RAM Design in Verilog

A behavioral Verilog implementation of an 8x8 RAM module expanded using address decoding logic and verified via functional simulation in Xilinx Vivado.

## Project Files
- **`ram_8_8.v`**: Synchronous 8x8 RAM with active-high Write Enable (`we`), Chip Select (`cs`), Output Enable (`oe`), synchronous reset (`rst`), and a bidirectional `inout` data bus.
- **`ram_8_8_tb_.v`**: Testbench exercising reset, write, and read cycles alongside decoder-based chip selection (`cs1`–`cs4`).

## Key Takeaways
- Handled bidirectional `inout` data bus contention (`XX` states) by aligning read/write address timing and managing high-impedance (`Z`) states.
- Verified functional timing waveforms in Xilinx Vivado Simulator.

## Simulation Waveform
![Simulation Waveform](Screenshot%202026-12-04%20163559.png)
