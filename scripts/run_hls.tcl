open_project proj_softmax
set_top softmax
add_files src/kernel.cpp
add_files -tb src/kernel_tb.cpp
open_solution "solution1" -flow_target vitis
set_part {xcvc1902-vsva2197-2MP-e-S}
create_clock -period 3.33 -name default

# COMMENT THESE OUT FOR DSE
# csim_design 
csynth_design
# cosim_design

exit