####################################################################################
# CARGAR EL DISEÑO Y CONSTRAINTS
####################################################################################

# 1.a FLOORPLAN - LOAD DESIGN
#ESTE ES EL ARCHIVO CREADO EN EL LAB 1, REVISE QUE SEA EL DIRECTORIO CORRECTO
set gate_verilog "${LAB1_RESULTS_DIR}/${DESIGN}.postcompile.gate.v" 

# Acá se carga en la ventana
read_verilog -top $DESIGN $gate_verilog
current_design $DESIGN

#ESTE ES EL ARCHIVO QUE COPIÓ DEL DIRECTORIO SCRIPTS DEL PROFESOR
set SDC_FILE 		"${LAB2_DIR}/scripts/fpu.sdc"
read_sdc $SDC_FILE

####################################################################################
# CREACIÓN DE ESCENARIOS DE ANÁLISIS
####################################################################################

# 1.b FLOORPLAN - SCENARIO CREATION
remove_corners -all
remove_modes -all
remove_scenarios -all

create_corner slow
create_corner fast

read_parasitic_tech \
	-tlup $TLUPLUS_MAX_FILE \
	-layermap $MAP_FILE \
	-name tlup_max

read_parasitic_tech \
	-tlup $TLUPLUS_MIN_FILE \
	-layermap $MAP_FILE \
	-name tlup_min

set_parasitics_parameters \
	-early_spec tlup_min \
	-late_spec tlup_min \
	-corners {fast}

set_parasitics_parameters \
	-early_spec tlup_max \
	-late_spec tlup_max \
	-corners {slow}

create_mode func
current_mode func
create_scenario -mode func -corner fast -name func_fast
create_scenario -mode func -corner slow -name func_slow

current_scenario func_fast
read_sdc $SDC_FILE

current_scenario func_slow
read_sdc $SDC_FILE

# SE GUARDA EL DISEÑO IMPORTADO
save_block -as ${DESIGN}_1_imported


####################################################################################
# ATRIBUTOS DE LAS CAPAS DE METAL Y TRACKS DE POWER
####################################################################################

# 1.c FLOORPLAN - LAYER ATTRIBUTES
set_attribute [get_layers M1] routing_direction vertical
set_attribute [get_layers M2] routing_direction horizontal
set_attribute [get_layers M3] routing_direction vertical
set_attribute [get_layers M4] routing_direction horizontal
set_attribute [get_layers M5] routing_direction vertical
set_attribute [get_layers M6] routing_direction horizontal
set_attribute [get_layers M7] routing_direction vertical
set_attribute [get_layers M8] routing_direction horizontal
set_attribute [get_layers M9] routing_direction vertical
set_attribute [get_layers MRDL] routing_direction horizontal

create_track_pattern -layer M1 -site unit -type uniform \
            -direction vertical -offsets { 0.037 } -spacing 0.074 \
            -mask_pattern { mask_one mask_two }

####################################################################################
# INICIALIZACIÓN DEL FLOORPLAN
####################################################################################
# 1.d FLOORPLAN - INITIALIZE_FLOORPLAN
initialize_floorplan \
  -flip_first_row true \
  -boundary {{0 0} {250 250}} \
  -core_offset {15 15 15 15}

# 1.f FLOORPLAN - PLACE_PINS
place_pins -ports [get_ports *]

# 1.g FLOORPLAN - REMAINING COMMANDS
# SE GENERAN Y CONECTAN LAS REDES DE POWER
create_net -power $NDM_POWER_NET
create_net -ground $NDM_GROUND_NET 

connect_pg_net -net $NDM_POWER_NET [get_pins -hierarchical "*/VDD"]
connect_pg_net -net $NDM_GROUND_NET [get_pins -hierarchical "*/VSS"]

# SE REALIZA UN PLACEMENT INICIAL
create_placement -floorplan -timing_driven
legalize_placement

# SE GUARDA EL DISEÑO CON EL FLOORPLAN CARGADOS
save_block -as ${DESIGN}_2_floorplan
