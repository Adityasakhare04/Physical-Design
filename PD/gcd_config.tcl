# Design-specific settings for the GCD example.
# Edit file paths and floorplan dimensions to match your project.

set design "design"
set top_module "ripple_carry_adder"
set synth_verilog "netlist.v"
set sdc_file "gcd_nangate45.sdc"

# Coordinates are in the units expected by your selected platform.
set core_area {1.5 1.5 38.0 38.0}
set die_area {0 0 42.0 42.0}
