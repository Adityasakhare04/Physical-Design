# Stage 0: Load design, initialize floorplan, insert tapcells and PDN.
# Requires helpers.tcl, flow_helpers.tcl, and platform vars to be sourced first.

read_libraries
read_verilog $synth_verilog
link_design $top_module
read_sdc $sdc_file

set_thread_count [cpu_count]
# Temporarily disable STA threading due to intermittent failures.
sta::set_thread_count 1

utl::metric "IFP::ord_version" [ord::openroad_git_describe]
utl::metric "IFP::instance_count" [sta::network_instance_count]

initialize_floorplan -site $site \
  -die_area $die_area \
  -core_area $core_area

source $tracks_file

# Remove buffers inserted by synthesis.
remove_buffers

if { $pre_placed_macros_file != "" } {
  source $pre_placed_macros_file
}

# Macro placement, if macros are present.
if { [have_macros] } {
  lassign $macro_place_halo halo_x halo_y
  set_macro_base_halo $halo_x $halo_y
  set report_dir [make_result_file ${design}_${platform}_rtlmp]
  rtl_macro_placer -report_directory $report_dir
}

# Tapcell insertion.
eval tapcell $tapcell_args ;# tclint-disable command-args

# Power distribution network.
source $pdn_cfg
pdngen
