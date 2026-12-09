# Stage 3: Detailed placement checkpoint and global routing.
# Requires CTS/timing repair to have run in the same OpenROAD session.

detailed_placement

# Capture utilization before fillers make it 100%.
utl::metric "DPL::utilization" [format %.1f [expr [rsz::utilization] * 100]]
utl::metric "DPL::design_area" [sta::format_area [rsz::design_area] 0]

set dpl_db [make_result_file ${design}_${platform}_dpl.db]
write_db $dpl_db

set verilog_file [make_result_file ${design}_${platform}.v]
write_verilog $verilog_file


# Ensure constant/signal nets 'one_' and 'zero_' are routable as normal signals by TritonRoute.
set block [ord::get_db_block]
foreach net_name {"one_" "zero_"} {
  set net [$block findNet $net_name]
  if {$net != "NULL"} {
    $net setSigType "SIGNAL"
  }
}

# Global routing.
pin_access

set route_guide [make_result_file ${design}_${platform}.route_guide]
global_route -guide_file $route_guide \
  -congestion_iterations 100 -verbose

set verilog_file [make_result_file ${design}_${platform}.v]
write_verilog -remove_cells $filler_cells $verilog_file

# Repair antennas after global routing.
utl::set_metrics_stage "grt__{}"
repair_antennas -iterations 5
check_antennas
utl::clear_metrics_stage
utl::metric "GRT::ANT::errors" [ant::antenna_violation_count]
