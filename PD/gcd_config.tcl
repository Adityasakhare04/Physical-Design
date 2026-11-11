# Design-specific settings for the GCD example.
# Edit file paths and floorplan dimensions to match your project.

set design "design"
set top_module "full_adder"
set synth_verilog "netlist.v"
set sdc_file "gcd_nangate45.sdc"

# Coordinates are in the units expected by your selected platform.
set die_area {0 0 100.13 100.8}
set core_area {10.07 11.2 90.25 91}
