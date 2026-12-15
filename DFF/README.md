# D Flip-Flop (DFF) Verification using UVM

This directory demonstrates the implementation of core **Universal Verification Methodology (UVM)** base classes and testbench components by verifying an **Asynchronous Active-Low Reset D Flip-Flop**.

## Design Under Test (DUT) Overview
* **Module:** Asynchronous Active-Low Reset D Flip-Flop
* **Signals:**
  * `clk` — Clock input (positive-edge triggered)
  * `rst_n` — Asynchronous active-low reset (`0` resets output immediately)
  * `d` — Data input
  * `q` — Data output

## UVM Testbench Architecture
This project explores how standard UVM components interact to drive stimulus, monitor pin-level activity, and validate functional correctness:

* **Sequence Item (`uvm_sequence_item`):** Encapsulates transaction-level data (`d`, `rst_n`, and sampled `q`) with field automation macros.
* **Sequence (`uvm_sequence`):** Generates constrained-random and directed stimulus (e.g., reset assertions, data toggles).
* **Sequencer (`uvm_sequencer`):** Routes generated transactions from the sequence to the driver.
* **Driver (`uvm_driver`):** Translates transaction-level items into pin-level wiggles on the virtual interface.
* **Monitor (`uvm_monitor`):** Samples interface signals passively and broadcasts observed transactions via an analysis port.
* **Agent (`uvm_agent`):** Encapsulates the sequencer, driver, and monitor into a reusable verification component.
* **Scoreboard (`uvm_scoreboard`):** Compares actual DUT outputs against a reference model to verify expected DFF behavior.
* **Environment (`uvm_env`):** Instantiates and connects the agent and scoreboard.
* **Test (`uvm_test`):** Configures the environment and starts the test sequences.

## Verification Scenarios Covered
* **Asynchronous Reset:** Verifying `q` clears to `0` immediately when `rst_n` goes low, independent of `clk`.
* **Normal Data Capture:** Verifying `q` latches the value of `d` on the rising edge of `clk` when `rst_n` is high.
* **Reset Recovery:** Ensuring proper output behavior immediately after `rst_n` is de-asserted.

## How to Run
1. Compile the DUT, interface, UVM package, and top-level testbench using your SystemVerilog simulator (Questa/ModelSim, VCS, Xcelium, or Vivado).
2. Run the simulation with `+UVM_TESTNAME=dff_test`.
