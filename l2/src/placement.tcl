####################################################################################
# POSICIONAMIENTO
####################################################################################

# 3.a PLACEMENT - PLACE_OPT
set_app_options -name time.disable_recovery_removal_checks -value false
set_app_options -name time.disable_case_analysis -value false
set_app_options -name place.coarse.continue_on_missing_scandef -value true
set_app_options -name opt.common.user_instance_name_prefix -value place

place_opt

# 3.c PLACEMENT - LEGALIZE_PLACEMENT
legalize_placement

# 3.d PLACEMENT - CHECK_LEGALITY
check_legality -verbose

# 3.d PLACEMENT - CHECK_LEGALITY (cont.)
save_block -as ${DESIGN}_4_placed

