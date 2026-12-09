# Modular GCD physical-design flow.
# Run from the directory containing the original helper/platform files.
# The stages share variables and OpenDB state; source them in order.

file mkdir design
source "helpers.tcl"
source "flow_helpers.tcl"
source "Nangate45/Nangate45.vars"
source "gcd_config.tcl"

source "00_setup_floorplan_pdn.tcl"
source "01_global_placement.tcl"
source "02_cts_timing_repair.tcl"
source "03_global_route.tcl"
source "04_detailed_route.tcl"
source "05_finish_reports.tcl"
