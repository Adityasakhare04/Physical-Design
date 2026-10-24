# read modules from Verilog file
read_verilog ripple_carry_adder.v
read_verilog full_adder.v

# elaborate design hierarchy
hierarchy -check -top ripple_carry_adder

# translate processes to netlists
proc
# remove unused cells and wires
clean
# show the generic netlist
show ripple_carry_adder

#perform optimization
opt
#resource sharing optimization
share -aggressive


# show the generic netlist
show ripple_carry_adder

# mapping to internal cell library
techmap
# mapping flip-flops to NangateOpenCellLibrary_typical.lib
dfflibmap -liberty NangateOpenCellLibrary_typical.lib
# mapping logic to NangateOpenCellLibrary_typical.lib
abc -liberty NangateOpenCellLibrary_typical.lib
# remove unused cells and wires
clean
#report design statistics
stat -liberty NangateOpenCellLibrary_typical.lib

# Write the current design to a Verilog file
write_verilog -noattr -noexpr -nohex -nodec netlist_final_opt.v 
