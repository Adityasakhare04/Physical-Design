# Stage 2: Clock-tree synthesis and setup/hold timing repair.
# Requires global placement stage to have run in the same OpenROAD session.

# Clone clock-tree inverters near register loads.
repair_clock_inverters

clock_tree_synthesis -root_buf $cts_buffer -buf_list $cts_buffer \
  -sink_clustering_enable \
  -sink_clustering_max_diameter $cts_cluster_diameter

# Repair clock nets and legalize clock buffers.
repair_clock_nets
detailed_placement

# Setup/hold timing repair.
set_propagated_clock [all_clocks]

# Placement parasitics are used for this flow stage.
set repair_timing_use_grt_parasitics 0
if { $repair_timing_use_grt_parasitics } {
  global_route -congestion_iterations 100
  estimate_parasitics -global_routing
} else {
  estimate_parasitics -placement
}

# Repair setup first, then hold without aborting flow on RSZ-0060.
repair_timing -setup -skip_gate_cloning
if {[catch {
  repair_timing -hold -skip_gate_cloning -hold_margin 0.0 -max_buffer_percent 50
} err]} {
  puts "WARN: Hold repair stopped early ($err); continuing flow to inspect downstream stages."
}

# Re-legalize after buffer insertion and update CTS checkpoint.
detailed_placement

set cts_db [make_result_file ${design}_${platform}_cts.db]
write_db $cts_db

# Post timing-repair reports.
report_worst_slack -min -digits 3
report_worst_slack -max -digits 3
report_tns -digits 3
report_check_types -max_slew -max_capacitance -max_fanout -violators -digits 3

utl::metric "RSZ::worst_slack_min" [sta::worst_slack -min]
utl::metric "RSZ::worst_slack_max" [sta::worst_slack -max]
utl::metric "RSZ::tns_max" [sta::total_negative_slack -max]
utl::metric "RSZ::hold_buffer_count" [rsz::hold_buffer_count]
