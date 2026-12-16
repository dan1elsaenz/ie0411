####################################################################################
# ENRUTAMIENTO
####################################################################################
# 5.a ROUTE - ROUTE_OPT SETUP
remove_ignored_layers -all
set_ignored_layers \
    -min_routing_layer  $MIN_ROUTING_LAYER \
    -max_routing_layer  $MAX_ROUTING_LAYER
    
route_opt

# 5.c ROUTE - CHECK_ROUTABILITY
check_routability

# 5.c ROUTE - CHECK_ROUTABILITY (cont.)
#SE GUARDA EL RESULTADO FINAL
save_block -as ${DESIGN}_6_routed

####################################################################################
# INSERCION DE CELDAS FILLERS
####################################################################################
# 5.d ROUTE - FILLER CELLS
set pnr_std_fillers "SAEDRVT14_FILL*"
set std_fillers ""
foreach filler $pnr_std_fillers { lappend std_fillers "*/${filler}" }
create_stdcell_filler -lib_cell $std_fillers

####################################################################################
# CONEXIÓN DE VDD/VSS
####################################################################################
connect_pg_net -net $NDM_POWER_NET [get_pins -hierarchical "*/VDD"]
connect_pg_net -net $NDM_GROUND_NET [get_pins -hierarchical "*/VSS"]

# 5.e ROUTE - REPORTS
####################################################################################
# ESCRITURA DE REPORTES Y RESULTADOS
####################################################################################
write_verilog "${LAB2_DIR}/results/${DESIGN}.pnr.gate.v"

report_utilization
report_timing
report_power 

save_block -as ${DESIGN}_7_finished


# (sin pregunta asociada) ROUTE - FINAL SIGNOFF OUTPUTS
change_names -rules verilog -verbose

write_verilog \
	-include {pg_netlist unconnected_ports} \
	${LAB2_DIR}/results/${DESIGN}.v

write_gds -design ${DESIGN}_7_finished \
	  -layer_map $GDS_MAP_FILE \
	  -keep_data_type \
	  -fill include \
	  -output_pin all \
	  -merge_files "$STD_CELL_GDS $SRAMLP_SINGLELP_GDS" \
	  -long_names \
	  ${LAB2_DIR}/results/${DESIGN}.gds

write_parasitics -output    {../results/${TOP_DESIGN}.spf}

