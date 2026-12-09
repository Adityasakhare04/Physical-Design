# SDC constraints for t1_riscv_cpu at 50 MHz (20.0 ns period)

create_clock [get_ports clk] -name core_clock -period 20.0

set_clock_uncertainty 0.2 [get_clocks core_clock]
set_clock_transition  0.2 [get_clocks core_clock]

# Apply input delay to all inputs, then clear/zero it on the clock port
set_input_delay  2.0 -clock core_clock [all_inputs]
set_input_delay  0.0 -clock core_clock [get_ports clk]

# Apply output delay to all outputs
set_output_delay 2.0 -clock core_clock [all_outputs]