# 
# Usage: To re-create this platform project launch xsct with below options.
# xsct C:\Users\domev\ECE520\Lab_5\int_gen_soc_ed\int_gen_soc_vitis\int_gen_plat_task\platform.tcl
# 
# OR launch xsct and run below command.
# source C:\Users\domev\ECE520\Lab_5\int_gen_soc_ed\int_gen_soc_vitis\int_gen_plat_task\platform.tcl
# 
# To create the platform in a different location, modify the -out option of "platform create" command.
# -out option specifies the output directory of the platform project.

platform create -name {int_gen_plat_task}\
-hw {C:\Users\domev\ECE520\Lab_5\int_gen_soc_ed\int_gen_bd_ed_wrapper.xsa}\
-proc {ps7_cortexa9_0} -os {standalone} -out {C:/Users/domev/ECE520/Lab_5/int_gen_soc_ed/int_gen_soc_vitis}

platform write
platform generate -domains 
platform active {int_gen_plat_task}
domain active {zynq_fsbl}
bsp reload
bsp setdriver -ip interrupt_generator_0 -driver none -ver {}
bsp write
bsp reload
catch {bsp regenerate}
domain active {standalone_domain}
bsp reload
bsp setdriver -ip interrupt_generator_0 -driver none -ver {}
bsp write
bsp reload
catch {bsp regenerate}
bsp write
platform generate
