# Usage with Vitis IDE:
# In Vitis IDE create a Single Application Debug launch configuration,
# change the debug type to 'Attach to running target' and provide this 
# tcl script in 'Execute Script' option.
# Path of this script: C:\Users\domev\ECE520\Lab_5\int_gen_soc_ed\int_gen_soc_vitis\int_gen_app_task_system\_ide\scripts\debugger_int_gen_app_task-default.tcl
# 
# 
# Usage with xsct:
# To debug using xsct, launch xsct and run below command
# source C:\Users\domev\ECE520\Lab_5\int_gen_soc_ed\int_gen_soc_vitis\int_gen_app_task_system\_ide\scripts\debugger_int_gen_app_task-default.tcl
# 
connect -url tcp:127.0.0.1:3121
targets -set -nocase -filter {name =~"APU*"}
rst -system
after 3000
targets -set -filter {jtag_cable_name =~ "Digilent Zybo Z7 210351BE7AB6A" && level==0 && jtag_device_ctx=="jsn-Zybo Z7-210351BE7AB6A-13722093-0"}
fpga -file C:/Users/domev/ECE520/Lab_5/int_gen_soc_ed/int_gen_soc_vitis/int_gen_app_task/_ide/bitstream/int_gen_bd_ed_wrapper.bit
targets -set -nocase -filter {name =~"APU*"}
loadhw -hw C:/Users/domev/ECE520/Lab_5/int_gen_soc_ed/int_gen_soc_vitis/int_gen_plat/export/int_gen_plat/hw/int_gen_bd_ed_wrapper.xsa -mem-ranges [list {0x40000000 0xbfffffff}] -regs
configparams force-mem-access 1
targets -set -nocase -filter {name =~"APU*"}
source C:/Users/domev/ECE520/Lab_5/int_gen_soc_ed/int_gen_soc_vitis/int_gen_app_task/_ide/psinit/ps7_init.tcl
ps7_init
ps7_post_config
targets -set -nocase -filter {name =~ "*A9*#0"}
dow C:/Users/domev/ECE520/Lab_5/int_gen_soc_ed/int_gen_soc_vitis/int_gen_app_task/Debug/int_gen_app_task.elf
configparams force-mem-access 0
targets -set -nocase -filter {name =~ "*A9*#0"}
con
