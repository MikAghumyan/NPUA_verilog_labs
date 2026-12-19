# Verilog Digital Design Labs

23 university exercises in digital logic, from a two-input gate network to overlapping sequence detectors and clocked memory. Each design sits beside a self-checking testbench. Simulations run with Icarus Verilog; no FPGA board is required.

## Run the labs

Install **GNU Make** and **Icarus Verilog** (`iverilog` and `vvp`). On Ubuntu or Debian:

```sh
sudo apt install make iverilog
```

From the repository root:

```sh
make test                  # Run all 23 testbenches
make list                  # Show individual targets
make adder_4bit            # Run one exercise
make binary_detector WAVES=1
gtkwave build/binary_detector.vcd
```

GTKWave is optional. The testbenches use SystemVerilog's `$fatal` with Icarus's `-g2012` mode to stop on a mismatch. A successful full run ends with `All 23 simulations passed.` GitHub Actions runs the same suite on pushes and pull requests. Use `make clean` to remove compiled simulations and waveforms.

## Lab index

Each link opens the design. Its testbench has the same filename with an added `_tb` suffix.

| Topic | Designs | What the tests check |
| --- | --- | --- |
| [01 · Logic](labs/01-logic) | [Gate network](labs/01-logic/gate.v), [Boolean function](labs/01-logic/boolean_function.v) | All input combinations; agreement between gate-level, dataflow and behavioral models on specified rows |
| [02 · Routing](labs/02-routing) | [2:1 mux](labs/02-routing/mux2_1.v), [4:1 mux](labs/02-routing/mux4_1.v), [1:4 demux](labs/02-routing/demux.v), [encoder](labs/02-routing/encoder.v), [decoder](labs/02-routing/decoder.v) | Every binary data, select and enable combination, including invalid one-hot inputs |
| [03 · Arithmetic](labs/03-arithmetic) | [Ripple-carry adder](labs/03-arithmetic/adder_4bit.v), [8-bit ALU](labs/03-arithmetic/alu.v), [population count](labs/03-arithmetic/counter_ones.v), [shift-and-add multiplier](labs/03-arithmetic/multiplier.v) | All 512 adder inputs and 4,096 multiplier pairs, ALU wraparound and bit counts from 0 to 32 |
| [04 · Storage](labs/04-storage) | [SR](labs/04-storage/sr_ff.v), [T](labs/04-storage/t_ff.v) and [falling-edge D](labs/04-storage/d_ff_falling_edge.v) flip-flops, [shift register](labs/04-storage/shift_register.v) | Reset, hold, toggle, edge sensitivity and parallel-load priority |
| [05 · Counters](labs/05-counters) | [4-bit counter](labs/05-counters/counter.v), [custom sequence](labs/05-counters/state_counter_dff.v) | Wraparound and the cycle 0 → 3 → 1 → 6 → 2 → 4 → 5 → 7 → 0 |
| [06 · State machines](labs/06-fsm) | [Moore cycle](labs/06-fsm/moore_cycle.v), [branching Moore machine](labs/06-fsm/moore_branch.v), [binary](labs/06-fsm/binary_detector.v) and [symbol](labs/06-fsm/symbol_detector.v) detectors | State transitions, output timing and overlapping matches |
| [07 · Memory](labs/07-memory) | [RAM](labs/07-memory/ram.v), [32 × 8 ROM](labs/07-memory/rom.v) | Writes, reads, overwrites, address isolation and every ROM byte from `A0` to `BF` |

## Reading a waveform: overlapping matches

The [binary detector testbench](labs/06-fsm/binary_detector_tb.v) sends bits most significant first. The first 12 bits contain two occurrences of `0111001` that share two bits:

```text
Input     011100111001
Match 1   0111001
Match 2        0111001
Output    000000100001
```

In GTKWave, add `clk`, `in`, `state` and `out`. This is a Mealy machine: the output goes high while the state is 6 and the final input bit is 1, **before** the rising edge. That edge returns the machine to state 2, retaining the shared `01` prefix.

## Design notes

- **Boolean function:** The behavioral truth table leaves inputs 3, 5 and 10 unspecified. The testbench checks for `x` on those rows and compares the two concrete implementations on all 16 rows.
- **D flip-flop:** The original lab uses unconventional control names. Pulling `r_n` low sets Q; pulling `s_n` low clears it. Asserting both produces `x`.
- **Multiplier:** This is a behavioral simulation model. A rising `mul` starts a calculation, and `ready` asserts after six rising clock edges at the default width.
- **RAM:** On a falling clock edge, `we = 0` writes and `we = 1` reads. The design defaults to a 28-bit address bus (256 MiB). The [testbench](labs/07-memory/ram_tb.v) uses 8 address bits (256 bytes) to keep simulation lightweight.
