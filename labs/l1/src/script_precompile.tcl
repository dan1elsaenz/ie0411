set std_cell_lib "/share/synopsys/libs/ie0411/nldm/saed14rvt_tt0p8v25c.db"
set link_library $std_cell_lib
set target_library $std_cell_lib

set opensparc "/share/synopsys/libs/ie0411/opensparc"
set iop "$opensparc/design/sys/iop"

set rtl_path {}
set rtl_path "$rtl_path $iop/fpu/rtl"
set rtl_path "$rtl_path $iop/common/rtl"
set rtl_path "$rtl_path $iop/pr_macro/rtl"
set rtl_path "$rtl_path $iop/srams/rtl"

set_app_var search_path "$search_path $iop/include $rtl_path "

analyze -f verilog [glob $opensparc/lib/m1/*]
analyze -f verilog [glob $opensparc/lib/u1/*]

foreach path $rtl_path {
	analyze -f verilog [glob $path/*.v]
}

elaborate fpu

source "../scripts/fpu.sdc"
 
report_timing -max_paths 5 -delay_type max  > ../results/fpu.precompile.max_timing_report
report_timing -max_paths 5 -delay_type min  > ../results/fpu.precompile.min_timing_report
report_area > ../results/fpu.precompile.area_report
write_file -hierarchy -format verilog -output ../results/fpu.precompile.gate.v
