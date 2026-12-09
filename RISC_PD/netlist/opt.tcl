# read modules from Verilog files
read_verilog adder.v
read_verilog alu.v
read_verilog alu_decoder.v
read_verilog controller.v
read_verilog data_mem.v
read_verilog datapath.v
read_verilog imm_extend.v
read_verilog instr_mem.v
read_verilog main_decoder.v
read_verilog mux2.v
read_verilog mux3.v
read_verilog mux4.v
read_verilog reg_file.v
read_verilog reset_ff.v
read_verilog riscv_cpu.v
read_verilog t1_riscv_cpu.v

# elaborate design hierarchy
hierarchy -check -top t1_riscv_cpu

# translate processes to netlists
proc
clean

# lower behavioral memories to flip-flops / logic
flatten
opt
memory
opt
clean

# resource sharing and optimization
share -aggressive
opt
clean

# mapping to internal cell library
techmap
dfflibmap -liberty NangateOpenCellLibrary_typical.lib
abc -liberty NangateOpenCellLibrary_typical.lib
clean

# report design statistics
stat -liberty NangateOpenCellLibrary_typical.lib

# write the current design to a Verilog file
write_verilog -noattr -noexpr -nohex -nodec netlist_final_opt.v
