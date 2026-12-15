set DESIGN_NAME                   "fpu"  
set DESIGN $DESIGN_NAME

##########################################################################################
set LAB1_WORK_DIR "/home/dsaenzo/ie0411/labs/lab1" ;
set LAB1_RESULTS_DIR "${LAB1_WORK_DIR}/results"
set LAB2_DIR "/home/dsaenzo/ie0411/labs/lab2" ;
##########################################################################################

##########################################################################################
# Library Setup Variables
##########################################################################################
set DESIGN_REF_PATH		  "/share/synopsys/libs/SAED14nm_PDK"
set DESIGN_REF_TECH_PATH          "${DESIGN_REF_PATH}/tech"

set ADDITIONAL_SEARCH_PATH      " \
        ${DESIGN_REF_PATH}/lib/stdcell_rvt/db_nldm \
        ${DESIGN_REF_PATH}/lib/stdcell_hvt/db_nldm \
        ${DESIGN_REF_PATH}/lib/stdcell_lvt/db_nldm \
	${DESIGN_REF_PATH}/lib/sram_lp/logic_synth/singlelp \
	${DESIGN_REF_PATH}/lib/io_std/db_nldm "

#multi-voltage, multi-corner
set LINK_LIBRARY_FILES   "* \
${DESIGN_REF_PATH}/lib/stdcell_rvt/db_nldm/saed14rvt_dlvl_ss0p72v125c_i0p72v.db \
${DESIGN_REF_PATH}/lib/stdcell_rvt/db_nldm/saed14rvt_dlvl_ss0p6v125c_i0p6v.db \
${DESIGN_REF_PATH}/lib/stdcell_rvt/db_nldm/saed14rvt_pg_ss0p72v125c.db \
${DESIGN_REF_PATH}/lib/stdcell_rvt/db_nldm/saed14rvt_ss0p72v125c.db \
${DESIGN_REF_PATH}/lib/stdcell_rvt/db_nldm/saed14rvt_ulvl_ss0p72v125c_i0p72v.db \
${DESIGN_REF_PATH}/lib/sram/logic_synth/single/saed14sram_ss0p72v125c.db "

#multi-voltage, multi-corner
set TARGET_LIBRARY_FILES   " \
${DESIGN_REF_PATH}/lib/stdcell_rvt/db_nldm/saed14rvt_dlvl_ss0p72v125c_i0p72v.db \
${DESIGN_REF_PATH}/lib/stdcell_rvt/db_nldm/saed14rvt_dlvl_ss0p6v125c_i0p6v.db \
${DESIGN_REF_PATH}/lib/stdcell_rvt/db_nldm/saed14rvt_pg_ss0p72v125c.db \
${DESIGN_REF_PATH}/lib/stdcell_rvt/db_nldm/saed14rvt_ss0p72v125c.db \
${DESIGN_REF_PATH}/lib/stdcell_rvt/db_nldm/saed14rvt_ulvl_ss0p72v125c_i0p72v.db \
${DESIGN_REF_PATH}/lib/sram/logic_synth/single/saed14sram_ss0p72v125c.db "

set NDM_REFERENCE_LIB_DIRS  " \
	${DESIGN_REF_PATH}/lib/stdcell_rvt/ndm/saed14rvt_frame_timing_ccs.ndm \
        ${DESIGN_REF_PATH}/lib/sram/ndm/saed14_sram_1rw_frame_only.ndm \
"

set TECH_FILE 		"${DESIGN_REF_TECH_PATH}/milkyway/saed14nm_1p9m_mw.tf"  
set MAP_FILE            "${DESIGN_REF_TECH_PATH}/star_rc/saed14nm_tf_itf_tluplus.map"  
set TLUPLUS_MAX_FILE    "${DESIGN_REF_TECH_PATH}/star_rc/max/saed14nm_1p9m_Cmax.tluplus"  
set TLUPLUS_MIN_FILE    "${DESIGN_REF_TECH_PATH}/star_rc/min/saed14nm_1p9m_Cmin.tluplus" 
set GDS_MAP_FILE        "${DESIGN_REF_TECH_PATH}/milkyway/saed14nm_1p9m_gdsout_mw.map"
set STD_CELL_GDS	"${DESIGN_REF_PATH}/lib/stdcell_rvt/gds/saed14rvt.gds"
set SRAMLP_SINGLELP_GDS	"${DESIGN_REF_PATH}/lib/sram_lp/gds/singlelp.gds"

###################################################################################
# CONFIGURACIONES INICIALES DE POWER Y ROUTING
###################################################################################
set NDM_POWER_NET                "VDD" ;#
set NDM_POWER_PORT               "VDD" ;#
set NDM_GROUND_NET               "VSS" ;#
set NDM_GROUND_PORT              "VSS" ;#

set MIN_ROUTING_LAYER            "M2"   ;# Min routing layer
set MAX_ROUTING_LAYER            "M8"   ;# Max routing layer

###################################################################################
# INICIALIZACIÓN DE LA LIBRERÍA
###################################################################################

set_host_options -max_cores 2

set link_library   $LINK_LIBRARY_FILES
set target_library $TARGET_LIBRARY_FILES

create_lib  -ref_libs $NDM_REFERENCE_LIB_DIRS  -technology $TECH_FILE ${DESIGN_NAME}_lib

read_parasitic_tech -tlup $TLUPLUS_MAX_FILE  -layermap  $MAP_FILE 
read_parasitic_tech -tlup $TLUPLUS_MIN_FILE  -layermap  $MAP_FILE 
