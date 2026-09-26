compile -exact_map

change_names -rules verilog

report_timing -max_paths 5 -delay_type max  > ../results/fpu.postcompile-max_timing_report
report_timing -max_paths 5 -delay_type min  > ../results/fpu.postcompile.min_timing_report
report_area > ../results/fpu.area_report
write_file -hierarchy -format verilog -output ../results/fpu.postcompile.gate.v
