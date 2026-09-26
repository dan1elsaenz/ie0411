---------------------------------------------------------------------------------------------------
       analyze
              Analyzes the specified HDL source files and stores the resulting
              templates into the specified library in a format ready  to  spe-
              cialize and elaborate to form linkable cells of a full design.

SYNTAX
       status analyze
               [-format verilog | sverilog | vhdl]
               [-define define_list]
               [-library library_name | -work library_name]
               [-uses design_libs_list]
               [-vcs vcs_opts]
               [-create_update]
               [-update]
               file_list

   Data Types
       define_list          string
       library_name         string
       design_libs_list     string
       vcs_opts             string
       file_list            list

ARGUMENTS
       -format verilog | sverilog | vhdl
              Specifies  the format of the files to be analyzed. The supported
              formats are Verilog, SystemVerilog, and VHDL.

       -define define_list
              Specifies a list of constant macros to be defined for  the  ses-
              sion of the analyze command. This is useful for the inclusion of
              Verilog or SystemVerilog code  enclosed  by  `ifdef/`endif  con-
              structs.   For  details,  see  the HDL Compiler for Verilog User
              Guide.

       -library library_name
              Specifies library_name as the current work library (whose  -path
              receives  all analyzed output files). The library_name should be
              previously established by the define_design_lib command.  Design
              libraries  (directories  containing template intermediate files)
              should not be confused with .db or .ddc linkage libraries (files
              containing design cells).
DESCRIPTION
       This command translates the specified HDL files and stores the interme-
       diate format in the specified library.

EXAMPLES
       The  following  example  analyzes  the packages.vhd file and stores the
       results in the MY_LIB design library:

         prompt> analyze -work MY_LIB -format vhdl packages.vhd

---------------------------------------------------------------------------------------------------

       elaborate
              Builds  a  design from the intermediate format of a Verilog mod-
              ule, a VHDL entity and architecture, or a VHDL configuration.

SYNTAX
       status elaborate
               design_name
               [-library library_name | -work library_name]
               [-architecture arch_name]
               [-parameters param_list]
               [-file_parameters file_list]
               [-update]
               [-ref]

   Data Types
       design_name      string
       library_name     string
       arch_name        string
       param_list       list
       file_list        list

ARGUMENTS
       design_name
              Specifies the name of the design to build.  The design can be  a
              Verilog module, a VHDL entity, or a VHDL configuration.

       -library library_name
              Specifies  the  library  name to which work is to be mapped.  By
              default, elaborate looks in the work library for the  design  to
              be  built.  Specifying -library allows you to temporarily change
              the library to which work is mapped.

       -work library_name
              Specifies an alias used for -library.

       -architecture arch_name
              Specifies the name of the architecture.  In  VHDL,  the  default
              architecture is the most recently analyzed architecture.

       -parameters param_list
              Specifies  a  list  of  design  parameters  enclosed  in quotes.
              Parameters within the list must be separated by commas.  A spec-
              ification can be based on parameter order (for example, "8,7,5")
              or on parameter names (for example, "N=>8,M=>6").  It is accept-
              able  to mix ordered and named parameter specifications, as long

DESCRIPTION
       The elaborate command builds a design from its intermediate representa-
       tion using the specified parameters.

       The syntax of the parameter specifications includes a  subset  of  VHDL
       syntax  plus  the  `h constant format of Verilog.  VHDL accepts all but
       the `h format.  Verilog  accepts  strings,  integers,  and  `h  values.
       Define  each  parameter  only  once; an error message is generated if a
       parameter is defined more than once.

       Parameters are not case-sensitive, so NUM is the same as num.

       For the -parameters option (but not in files specified by -file_parame-
       ters),  the  parameter  specification must be specially delimited.  The
       parameter specification can be enclosed in double quotation marks  ("),
       but  this  is  not  advised if the specification itself includes string
       values.  Instead, use the special parameter-delimiter,  which  brackets
       the parameter specification syntax.  The parameter-delimiter starts and
       ends with `#' (hash).  For multi-line strings put backslashes  (\\)  as
       the last character in the line.  This is because "#" is properly recog-
       nized as a string constant.

       Spaces can be inserted in the middle of the parameter  string  to  make
       your  script  easier to read, but you must either enclose the parameter
       string in double quotation marks ("), or escape the spaces using  back-
       slashes (\\).

---------------------------------------------------------------------------------------------------

NAME
       compile
              Performs  logic-level  and gate-level synthesis and optimization
              on the current design.

SYNTAX
       status compile
               [-no_map]
               [-map_effort medium | high]
               [-area_effort none | low | medium | high]
               [-incremental_mapping]
               [-exact_map]
               [-ungroup_all]
               [-boundary_optimization]
               [-auto_ungroup area | delay]
               [-no_design_rule
                | -only_design_rule
                | -only_hold_time]
               [-scan]
               [-top]
               [-power_effort none | low | medium | high]
               [-gate_clock]

The compile command performs logic-level and gate-level  synthesis  and
       optimization  on  the  current  design.   Optimization is controlled by
       user-specified constraints on the design.  These  constraints  describe
       goals for the optimization process, such as making the smallest circuit
       possible or trying to make specified  outputs  arrive  by  a  specified
       time.   The optimization process trades off timing and area constraints
       to provide the smallest possible circuit that  meets  specified  timing
       requirements.  Values for the area and speed of components used in syn-
       thesizing and optimizing the design are  obtained  from  user-specified
       libraries.

       Constraints  fall  into  one of two categories: design rule constraints
       and optimization constraints.  Design rule constraints reflect technol-
       ogy-specific  restrictions  that  must  be met for a design to function
       correctly.  Optimization constraints reflect less critical design goals
       and  restrictions  that are desirable but not crucial for the operation
       of a design.

       The design rule constraints are max_transition, max_fanout, max_capaci-
       tance,  and  min_capacitance.   All  other constraints are optimization
       constraints.  Examples include maximum delay and maximum area.

       During optimization, both types of constraints are considered; however,
       precedence  is given to meeting design rule constraints.  The min_delay
       and fix_hold constraints are treated  similarly  to  design  rule  con-
       straints,  except  that they have lower priority than the maximum delay
       constraints.  The priority given to various constraints can be modified
       by using the set_cost_priority command.

---------------------------------------------------------------------------------------------------

NAME
       report_timing
              Displays timing information about a design.

SYNTAX
       status report_timing
               [-to to_list
                | -rise_to rise_to_list
                | -fall_to fall_to_list]
               [-from from_list
                | -rise_from rise_from_list
                | -fall_from fall_from_list]
               [-through through_list]
               [-rise_through rise_through_list]
               [-fall_through fall_through_list]
               [-exclude exclude_list
                | -rise_exclude rise_exclude_list
                | -fall_exclude fall_exclude_list]
               [-path_type short | full | full_clock | full_clock_expanded | only | end]
               [-delay_type min | min_rise | min_fall | max | max_rise | max_fall]
               [-nworst paths_per_endpoint]
               [-max_paths max_path_count]
               [-input_pins]
               [-nets]
               [-transition_time]
               [-crosstalk_delta]
               [-capacitance]
               [-effective_capacitance]
               [-attributes]
               [-physical]
               [-slack_greater_than greater_slack_limit]
               [-slack_lesser_than lesser_slack_limit]
               [-lesser_path max_path_delay]
               [-greater_path min_path_delay]
               [-loops]
               [-enable_preset_clear_arcs]
               [-significant_digits digits]
               [-nosplit]
               [-sort_by group | slack]
               [-group group_name]
               [-trace_latch_borrow]
               [-derate]
               [-normalized_slack]
               [-scenarios scenario_list]
               [-temperature]
               [-voltage]

DESCRIPTION
       The report_timing command provides a report of timing  information  for
       the  current design.  By default, the report_timing command reports the
       single worst setup path in each clock group.

       The command options let you specify the number of paths  reported,  the
       types  of  paths  reported,  and  the  amount of detail included in the
       report.  You can restrict the scope of paths reported  by  startpoints,
       endpoints,  and  intermediate  points  by  using  the  -from,  -to, and
       -through  options;  and  by  slack  or  clock  group   by   using   the
       -slack_lesser_than and -group options.

       The timing report starts by showing the primary command settings, oper-
       ating conditions, path startpoint, path endpoint, path group name,  and
       path  timing  check  type (max for a setup check, min for a hold check,
       and so on).

       A table in the report shows point-by-point  accounting  of  the  delays
       along  the path from the startpoint to the endpoint.  The default table
       has columns labeled Point, Incr, and  Path.   These  columns  list  the
       points  (cell pins) along the path, the incremental contribution to the
       delay at each point, and the cumulative delay up to that point, respec-
       tively.   Hierarchical  boundary  crossings are listed as well, showing
       zero incremental delay at each crossing.  You  can  optionally  display
       net  delays in the report by using the -input_pins option and net names
       by using the -nets option.

       The symbols "r" and "f" in the Path column indicate the  sense  of  the
       signal transition, either rising or falling, at that point in the path.

       For  a setup check, the path starts with the launch clock edge and ends
       at the data input of the capture device.  The data arrival  time  shown
       in  the  table  is  the  amount  of elapsed time from the source of the
       launch clock edge to the arrival of data at the endpoint,  taking  into
       consideration the longest possible delays along the path.

       Following  this  is  the accounting for the required arrival time.  The
       data required time shown in the table is the latest  allowable  arrival
       time for the data at the path endpoint, taking into account the nominal
       capture clock edge time, the clock  network  delay,  the  clock  uncer-
       tainty,  the least possible delay along the clock path, and the library
       setup time requirement for the capture device.

       The slack value shown at the end of the report  is  the  data  required
       time  minus  the data arrival time.  This represents the amount of time
       by which the timing constraint is met.

           Point                                    Incr       Path
           -----------------------------------------------------------
           input external delay                     0.00       0.00 r
           c (in)                                   0.00       0.00 r
           u1/Z (IVA)                               0.54       0.54 f
           u0/Z (NR2)                               1.20       1.74 r
           u8/Z (IVA)                               0.43       2.17 f
           u7/Z (OR3)                               1.24       3.41 f
           z2 (out)                                 0.00       3.41 f
           data arrival time                                   3.41

           max_delay                                0.00       0.00
           output external delay                    0.00       0.00
           data required time                                  0.00
           -----------------------------------------------------------
           data required time                                  0.00
           data arrival time                                  -3.41
           -----------------------------------------------------------
           slack (VIOLATED)                                   -3.41

---------------------------------------------------------------------------------------------------

NAME
       report_area
              Displays area information for the current design or instance.

SYNTAX
       status report_area
               [-nosplit]
               [-physical]
               [-hierarchy]
               [-designware]
               [-individual_site_def_util]

ARGUMENTS
       -nosplit
              Prevents  line  splitting.   Most  of  the design information is
              listed in fixed-width columns.  If the information for  a  given
              field  exceeds  the column width, the next field begins on a new
              line, starting in the correct column.

       -physical
              Reports the size of the core area and the aspect  ratio  of  the
              design.

       -hierarchy
              Reports  the  area  used  by  cells across the design hierarchy.
              Reports the absolute value and the percentage of  area  consumed
              by  each  of  the  cells across the hierarchy.  This option also
              reports the details of area contribution by combinational,  non-
              combinational,  and  macro or black box cells. The "black boxes"
              column includes macro area.

       -designware
              Reports the area of synthetic cells.  There  are  two  types  of
              synthetic cells:
              o Datapath cells
                The datapath cells are extracted complex datapath cells.

              o DesignWare singleton cells
                The  DesignWare  singleton  cells are instantiated or inferred
                synthetic component cells.

              The report shows the total synthetic cell  area  and  the  total
              datapath  cell area. If the synthetic cells are ungrouped during
              compile, the report shows the estimated area  of  the  ungrouped
              synthetic cells.

DESCRIPTION
       The report_area command lists  the  area  statistics  for  the  current
       instance or the current design. The report includes combinational, non-
       combinational, and  total  area  information.   If  you  set  the  cur-
       rent_instance  command,  the report is generated for the design of that
       instance.  Otherwise the report is generated for the current design.

       The number of combinational cells, number of sequential cells, and  the
       number of macros/black boxes only include leaf cells.

       Note  that  the number of macros reported by the report_area command is
       based on information from the logic libraries.  This number can  differ
       from what is returned by the all_macro_cells command, which is based on
       information from the  physical  libraries.  For  the  purposes  of  the
       report_area command, macros and leaf-level black box cells are reported
       together. The report_area macro_cell count also includes  padcells  and
       power switches. Hierarchical black-box cells are not counted because no
       area is associated with them.

       Also note that the core area numbers reported by the  report_area  com-
       mand is the bounding box of the core area rather than the defined rect-
       linear shape.

---------------------------------------------------------------------------------------------------

NAME
       write_file
              Writes a design netlist or schematic from memory to a file.

SYNTAX
       int write_file
               [-format output_format]
               [-hierarchy]
               [-no_implicit]
               [-output output_file_name]
               [-scenarios scenario_list]
               [-library library_name]
               [-include_anchor_cells]
               [-exclude_references reference_names]
               [-pg]
               [-wrapper_file output_file_name]
               [-netlist_file output_file_name]
               [design_list]
               [-key_file key_file_path]
               [-encrypt]

   Data Types
       output_format        string
       output_file_name     string
       scenario_list        list
       library_name         string
       reference_names      list
       design_list          list

DESCRIPTION
       This command saves the designs from memory to disk.   If  a  design  is
       modified  in  the tool, you must use the write_file command to save the
       design.

   Multicorner-Multimode Support
       When writing in ddc format, constraint data for all scenarios is  saved
       by  default.   You  can  use the -scenarios option to specify a list of
       scenarios that should be saved.

---------------------------------------------------------------------------------------------------

NAME
       set - Read and write variables

SYNOPSIS
       set varName ?value?

DESCRIPTION
       Returns the value of variable varName.  If value is specified, then set
       the value of varName to value, creating a new variable if one does  not
       already  exist,  and  return  its  value.   If varName contains an open
       parenthesis and ends with a close parenthesis, then  it  refers  to  an
       array  element:   the  characters before the first open parenthesis are
       the name of the array, and the characters between the  parentheses  are
       the index within the array.  Otherwise varName refers to a scalar vari-
       able.

       If varName includes namespace qualifiers  (in  the  array  name  if  it
       refers  to  an  array  element), or if varName is unqualified (does not
       include the names of any containing namespaces)  but  no  procedure  is
       active,  varName  refers  to a namespace variable resolved according to
       the rules described under NAME RESOLUTION in the namespace manual page.

       If  a  procedure  is  active  and  varName is unqualified, then varName
       refers to a parameter or local variable of the procedure,  unless  var-
       Name  was  declared  to  resolve differently through one of the global,
       variable or upvar commands.

---------------------------------------------------------------------------------------------------

NAME
       foreach
              Specifies  the  control structure for list traversal loop execu-
              tion.

SYNTAX
       status foreach

ARGUMENTS
       The foreach command has no arguments.

DESCRIPTION
       This command iteratively executes commands while  successively  setting
       the  variable_name  argument  to  each member of list_expression.  Note
       that this changes the type of the variable_name argument for each iter-
       ation of the loop.

       The  list_expression argument is evaluated upon execution and converted
       to a list-type expression, as  appropriate.   Commands  in  loop_state-
       ment_block  are  executed once for each member in the list that results
       from evaluating the list_expression argument.  On each loop  iteration,
       the  variable_name  argument  is  set  to each successive member in the
       list.

       The variable specified by the  variable_name  argument  and  its  value
       remain  after  the  loop  terminates.   If  the foreach command is used
       within a user-defined function, the variable_name variable is local  to
       that function.

       The return value of the foreach command is the return value of the last
       command executed.  If no commands execute, the return value is 0.

       The break and continue commands modify the standard  execution  of  the
       foreach  command. See the break and continue command man pages for more
       information.

       You can redirect the output of the foreach command  to  a  file.   This
       file  contains  the  output of any commands executed in the body of the
       foreach command.

---------------------------------------------------------------------------------------------------

NAME
       source Read a file and evaluate it as a Tcl script.

SYNTAX
       string source
               [-echo] [-verbose] [-continue_on_error] file

   Data Types
       file     string

ARGUMENTS
       -echo  Echoes each command as it is executed.  Note that this option is
              a non-standard extension to Tcl.

       -verbose
              Displays the result of each command executed.  Note  that  error
              messages  are  displayed regardless.  Also note that this option
              is a non-standard extension to Tcl.

       -continue_on_error
              Don't stop script on errors.  Similar to setting the shell vari-
              able sh_continue_on_error to true, but only applies to this par-
              ticular script.

       file   Script file to read.

DESCRIPTION
       The source command takes the contents of the specified file and  passes
       it  to  the  command  interpreter  as a text script.  The result of the
       source command is the result of the  last  command  executed  from  the
       file.   If  an  error  occurs in evaluating the contents of the script,
       then the source command returns that error.  If  a  return  command  is
       invoked  from within the file, the remainder of the file is skipped and
       the source command returns normally with the  result  from  the  return
       command.

       By  default,  source  works  quietly, like UNIX.  It is possible to get
       various other intermediate information from the  source  command  using
       the  -echo  and -verbose options.  The -echo option echoes each command
       as it appears in the script.  The -verbose option echoes the result  of
       each command after execution.

       NOTE: To emulate the behavior of the dc_shell include command, use both
       of these options.

       The file name can be a fully expanded file name and can  begin  with  a
       tilde.  Under normal circumstances, the file is searched for based only
       on   what   you   typed.    However,    if    the    system    variable
       sh_source_uses_search_path  is  set to "true", the file is searched for
       based on the path established with the search_path variable.
