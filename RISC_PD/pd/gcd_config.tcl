# Design-specific settings for the GCD example.
# Edit file paths and floorplan dimensions to match your project.

set design "t1_riscv_cpu"
set top_module "t1_riscv_cpu"
set synth_verilog "netlist_final_opt.v"
set sdc_file "gcd_nangate45.sdc"

# Coordinates are in the units expected by your selected platform.
set core_area {5.0 5.0 250.0 250.0}
set die_area {0.0 0.0 255.0 255.0}
