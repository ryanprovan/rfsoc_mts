
################################################################
# This is a generated script based on design: rfsoc_mts
#
# Though there are limitations about the generated script,
# the main purpose of this utility is to make learning
# IP Integrator Tcl commands easier.
################################################################

namespace eval _tcl {
proc get_script_folder {} {
   set script_path [file normalize [info script]]
   set script_folder [file dirname $script_path]
   return $script_folder
}
}
variable script_folder
set script_folder [_tcl::get_script_folder]

################################################################
# Check if script is running in correct Vivado version.
################################################################
set scripts_vivado_version 2025.2
set current_vivado_version [version -short]

if { [string first $scripts_vivado_version $current_vivado_version] == -1 } {
   puts ""
   if { [string compare $scripts_vivado_version $current_vivado_version] > 0 } {
      catch {common::send_gid_msg -ssname BD::TCL -id 2042 -severity "ERROR" " This script was generated using Vivado <$scripts_vivado_version> and is being run in <$current_vivado_version> of Vivado. Sourcing the script failed since it was created with a future version of Vivado."}

   } else {
     catch {common::send_gid_msg -ssname BD::TCL -id 2041 -severity "ERROR" "This script was generated using Vivado <$scripts_vivado_version> and is being run in <$current_vivado_version> of Vivado. Please run the script in Vivado <$scripts_vivado_version> then open the design in Vivado <$current_vivado_version>. Upgrade the design by running \"Tools => Report => Report IP Status...\", then run write_bd_tcl to create an updated script."}

   }

   return 1
}

################################################################
# START
################################################################

# To test this script, run the following commands from Vivado Tcl console:
# source rfsoc_mts_script.tcl

# If there is no project opened, this script will create a
# project, but make sure you do not have an existing project
# <./myproj/project_1.xpr> in the current working folder.

set overlay_name block_design
set list_projs [get_projects -quiet]
if { $list_projs eq "" } {
   create_project ${overlay_name} ${overlay_name} -part xczu28dr-ffvg1517-2-e
   set board_parts [lsort [get_board_parts -quiet xilinx.com:zcu111:part0:*]]
   if {![llength $board_parts]} {
      error "Install the ZCU111 board files from the Vivado Board Store."
   }
   set_property BOARD_PART [lindex $board_parts end] [current_project]
}

set_property ip_repo_paths [file normalize "$script_folder/../../iprepo"] [current_project]
update_ip_catalog
add_files -fileset constrs_1 -norecurse [file join $script_folder mts.xdc]


# CHANGE DESIGN NAME HERE
variable design_name
set design_name rfsoc_mts

# If you do not already have an existing IP Integrator design open,
# you can create a design using the following command:
#    create_bd_design $design_name

# Creating design if needed
set errMsg ""
set nRet 0

set cur_design [current_bd_design -quiet]
set list_cells [get_bd_cells -quiet]

if { ${design_name} eq "" } {
   # USE CASES:
   #    1) Design_name not set

   set errMsg "Please set the variable <design_name> to a non-empty value."
   set nRet 1

} elseif { ${cur_design} ne "" && ${list_cells} eq "" } {
   # USE CASES:
   #    2): Current design opened AND is empty AND names same.
   #    3): Current design opened AND is empty AND names diff; design_name NOT in project.
   #    4): Current design opened AND is empty AND names diff; design_name exists in project.

   if { $cur_design ne $design_name } {
      common::send_gid_msg -ssname BD::TCL -id 2001 -severity "INFO" "Changing value of <design_name> from <$design_name> to <$cur_design> since current design is empty."
      set design_name [get_property NAME $cur_design]
   }
   common::send_gid_msg -ssname BD::TCL -id 2002 -severity "INFO" "Constructing design in IPI design <$cur_design>..."

} elseif { ${cur_design} ne "" && $list_cells ne "" && $cur_design eq $design_name } {
   # USE CASES:
   #    5) Current design opened AND has components AND same names.

   set errMsg "Design <$design_name> already exists in your project, please set the variable <design_name> to another value."
   set nRet 1
} elseif { [get_files -quiet ${design_name}.bd] ne "" } {
   # USE CASES: 
   #    6) Current opened design, has components, but diff names, design_name exists in project.
   #    7) No opened design, design_name exists in project.

   set errMsg "Design <$design_name> already exists in your project, please set the variable <design_name> to another value."
   set nRet 2

} else {
   # USE CASES:
   #    8) No opened design, design_name not in project.
   #    9) Current opened design, has components, but diff names, design_name not in project.

   common::send_gid_msg -ssname BD::TCL -id 2003 -severity "INFO" "Currently there is no design <$design_name> in project, so creating one..."

   create_bd_design $design_name

   common::send_gid_msg -ssname BD::TCL -id 2004 -severity "INFO" "Making design <$design_name> as current_bd_design."
   current_bd_design $design_name

}

common::send_gid_msg -ssname BD::TCL -id 2005 -severity "INFO" "Currently the variable <design_name> is equal to \"$design_name\"."

if { $nRet != 0 } {
   catch {common::send_gid_msg -ssname BD::TCL -id 2006 -severity "ERROR" $errMsg}
   return $nRet
}

set bCheckIPsPassed 1
##################################################################
# CHECK IPs
##################################################################
set bCheckIPs 1
if { $bCheckIPs == 1 } {
   set list_check_ips "\ 
xilinx.com:ip:xlconcat:2.1\
xilinx.com:ip:zynq_ultra_ps_e:3.5\
xilinx.com:ip:proc_sys_reset:5.0\
xilinx.com:ip:smartconnect:1.0\
xilinx.com:ip:axi_intc:4.1\
xilinx.com:ip:usp_rf_data_converter:2.6\
strathsdr.org:RFSoC:rfsoc_axis_combiner:1.0\
xilinx.com:ip:clk_wiz:6.0\
xilinx.com:ip:xpm_cdc_gen:1.0\
xilinx.com:ip:util_ds_buf:2.2\
xilinx.com:ip:axi_bram_ctrl:4.1\
xilinx.com:ip:axis_clock_converter:1.1\
xilinx.com:ip:axis_dwidth_converter:1.1\
xilinx.com:ip:axis_register_slice:1.1\
xilinx.com:ip:blk_mem_gen:8.4\
StrathSDR:mts:bram_player:1.0\
xilinx.com:ip:axi_gpio:2.0\
xilinx.com:ip:axis_broadcaster:1.1\
StrathSDR:mts:bram_capture:1.0\
"

   set list_ips_missing ""
   common::send_gid_msg -ssname BD::TCL -id 2011 -severity "INFO" "Checking if the following IPs exist in the project's IP catalog: $list_check_ips ."

   foreach ip_vlnv $list_check_ips {
      set ip_obj [get_ipdefs -all $ip_vlnv]
      if { $ip_obj eq "" } {
         lappend list_ips_missing $ip_vlnv
      }
   }

   if { $list_ips_missing ne "" } {
      catch {common::send_gid_msg -ssname BD::TCL -id 2012 -severity "ERROR" "The following IPs are not found in the IP Catalog:\n  $list_ips_missing\n\nResolution: Please add the repository containing the IP(s) to the project." }
      set bCheckIPsPassed 0
   }

}

if { $bCheckIPsPassed != 1 } {
  common::send_gid_msg -ssname BD::TCL -id 2023 -severity "WARNING" "Will not continue with creation of design due to the error(s) above."
  return 3
}

##################################################################
# DESIGN PROCs
##################################################################


# Hierarchical cell: adc_20
proc create_hier_cell_adc_20 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_adc_20() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:aximm_rtl:1.0 S_AXI

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:axis_rtl:1.0 S_AXIS


  # Create pins
  create_bd_pin -dir I -type clk s_axis_aclk
  create_bd_pin -dir I -type rst s_axis_aresetn
  create_bd_pin -dir I -type rst dw_aresetn
  create_bd_pin -dir I -type clk m_axis_aclk
  create_bd_pin -dir I -type rst m_axis_aresetn
  create_bd_pin -dir I trigger

  # Create instance: bram_ctrl, and set properties
  set bram_ctrl [ create_bd_cell -type ip -vlnv xilinx.com:ip:axi_bram_ctrl:4.1 bram_ctrl ]
  set_property -dict [list \
    CONFIG.DATA_WIDTH {64} \
    CONFIG.READ_LATENCY {3} \
    CONFIG.SINGLE_PORT_BRAM {1} \
  ] $bram_ctrl


  # Create instance: axis_clock_converter, and set properties
  set axis_clock_converter [ create_bd_cell -type ip -vlnv xilinx.com:ip:axis_clock_converter:1.1 axis_clock_converter ]
  set_property CONFIG.IS_ACLK_ASYNC {1} $axis_clock_converter


  # Create instance: axis_dwidth_converter, and set properties
  set axis_dwidth_converter [ create_bd_cell -type ip -vlnv xilinx.com:ip:axis_dwidth_converter:1.1 axis_dwidth_converter ]
  set_property CONFIG.M_TDATA_NUM_BYTES {8} $axis_dwidth_converter


  # Create instance: bmg, and set properties
  set bmg [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 bmg ]
  set_property -dict [list \
    CONFIG.Memory_Type {True_Dual_Port_RAM} \
    CONFIG.PRIM_type_to_Implement {URAM} \
    CONFIG.Port_B_Clock {100} \
    CONFIG.Port_B_Enable_Rate {100} \
    CONFIG.Port_B_Write_Rate {50} \
    CONFIG.READ_LATENCY_A {3} \
    CONFIG.READ_LATENCY_B {3} \
    CONFIG.Use_RSTB_Pin {true} \
  ] $bmg


  # Create instance: bram_capture, and set properties
  set bram_capture [ create_bd_cell -type ip -vlnv StrathSDR:mts:bram_capture:1.0 bram_capture ]
  set_property -dict [list \
    CONFIG.DATAWIDTH {64} \
    CONFIG.MEM_SIZE_BYTES {16384} \
  ] $bram_capture


  set_property -dict [ list \
   CONFIG.MASTER_TYPE {BRAM_CTRL} \
 ] [get_bd_intf_pins $bram_capture/BRAM_A]

  # Create interface connections
  connect_bd_intf_net -intf_net axi_bram_ctrl_0_BRAM_PORTA [get_bd_intf_pins bram_ctrl/BRAM_PORTA] [get_bd_intf_pins bmg/BRAM_PORTA]
  connect_bd_intf_net -intf_net axis_clock_converter_M_AXIS [get_bd_intf_pins bram_capture/S_AXIS] [get_bd_intf_pins axis_clock_converter/M_AXIS]
  connect_bd_intf_net -intf_net axis_dwidth_converter_0_M_AXIS [get_bd_intf_pins axis_clock_converter/S_AXIS] [get_bd_intf_pins axis_dwidth_converter/M_AXIS]
  connect_bd_intf_net -intf_net bram_capture_0_BRAM_A [get_bd_intf_pins bram_capture/BRAM_A] [get_bd_intf_pins bmg/BRAM_PORTB]
  connect_bd_intf_net -intf_net ps8_0_axi_periph_M06_AXI [get_bd_intf_pins S_AXI] [get_bd_intf_pins bram_ctrl/S_AXI]
  connect_bd_intf_net -intf_net usp_rf_data_converter_0_m20_axis [get_bd_intf_pins S_AXIS] [get_bd_intf_pins axis_dwidth_converter/S_AXIS]

  # Create port connections
  connect_bd_net -net Net1  [get_bd_pins m_axis_aclk] \
  [get_bd_pins bram_ctrl/s_axi_aclk] \
  [get_bd_pins axis_clock_converter/m_axis_aclk] \
  [get_bd_pins bram_capture/axis_aclk]
  connect_bd_net -net clk_wiz_adc1_clk_out1  [get_bd_pins s_axis_aclk] \
  [get_bd_pins axis_clock_converter/s_axis_aclk] \
  [get_bd_pins axis_dwidth_converter/aclk]
  connect_bd_net -net dw_aresetn_1  [get_bd_pins dw_aresetn] \
  [get_bd_pins axis_dwidth_converter/aresetn]
  connect_bd_net -net s_axi_aresetn_1  [get_bd_pins m_axis_aresetn] \
  [get_bd_pins bram_ctrl/s_axi_aresetn] \
  [get_bd_pins axis_clock_converter/m_axis_aresetn] \
  [get_bd_pins bram_capture/axis_resetn]
  connect_bd_net -net s_axi_aresetn_2  [get_bd_pins s_axis_aresetn] \
  [get_bd_pins axis_clock_converter/s_axis_aresetn]
  connect_bd_net -net trigger_1  [get_bd_pins trigger] \
  [get_bd_pins bram_capture/trigger]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: adc_32
proc create_hier_cell_adc_32 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_adc_32() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:aximm_rtl:1.0 S_AXI

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:axis_rtl:1.0 S_AXIS


  # Create pins
  create_bd_pin -dir I -type clk s_axis_aclk
  create_bd_pin -dir I -type rst s_axis_aresetn
  create_bd_pin -dir I -type rst dw_aresetn
  create_bd_pin -dir I -type clk m_axis_aclk
  create_bd_pin -dir I -type rst m_axis_aresetn
  create_bd_pin -dir I trigger

  # Create instance: bram_ctrl, and set properties
  set bram_ctrl [ create_bd_cell -type ip -vlnv xilinx.com:ip:axi_bram_ctrl:4.1 bram_ctrl ]
  set_property -dict [list \
    CONFIG.DATA_WIDTH {64} \
    CONFIG.READ_LATENCY {3} \
    CONFIG.SINGLE_PORT_BRAM {1} \
  ] $bram_ctrl


  # Create instance: axis_clock_converter, and set properties
  set axis_clock_converter [ create_bd_cell -type ip -vlnv xilinx.com:ip:axis_clock_converter:1.1 axis_clock_converter ]
  set_property CONFIG.IS_ACLK_ASYNC {1} $axis_clock_converter


  # Create instance: axis_dwidth_converter, and set properties
  set axis_dwidth_converter [ create_bd_cell -type ip -vlnv xilinx.com:ip:axis_dwidth_converter:1.1 axis_dwidth_converter ]
  set_property CONFIG.M_TDATA_NUM_BYTES {8} $axis_dwidth_converter


  # Create instance: bmg, and set properties
  set bmg [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 bmg ]
  set_property -dict [list \
    CONFIG.Memory_Type {True_Dual_Port_RAM} \
    CONFIG.PRIM_type_to_Implement {URAM} \
    CONFIG.Port_B_Clock {100} \
    CONFIG.Port_B_Enable_Rate {100} \
    CONFIG.Port_B_Write_Rate {50} \
    CONFIG.READ_LATENCY_A {3} \
    CONFIG.READ_LATENCY_B {3} \
    CONFIG.Use_RSTB_Pin {true} \
  ] $bmg


  # Create instance: bram_capture, and set properties
  set bram_capture [ create_bd_cell -type ip -vlnv StrathSDR:mts:bram_capture:1.0 bram_capture ]
  set_property -dict [list \
    CONFIG.DATAWIDTH {64} \
    CONFIG.MEM_SIZE_BYTES {16384} \
  ] $bram_capture


  set_property -dict [ list \
   CONFIG.MASTER_TYPE {BRAM_CTRL} \
 ] [get_bd_intf_pins $bram_capture/BRAM_A]

  # Create interface connections
  connect_bd_intf_net -intf_net axi_bram_ctrl_0_BRAM_PORTA [get_bd_intf_pins bram_ctrl/BRAM_PORTA] [get_bd_intf_pins bmg/BRAM_PORTA]
  connect_bd_intf_net -intf_net axis_clock_converter_M_AXIS [get_bd_intf_pins bram_capture/S_AXIS] [get_bd_intf_pins axis_clock_converter/M_AXIS]
  connect_bd_intf_net -intf_net axis_dwidth_converter_0_M_AXIS [get_bd_intf_pins axis_clock_converter/S_AXIS] [get_bd_intf_pins axis_dwidth_converter/M_AXIS]
  connect_bd_intf_net -intf_net bram_capture_0_BRAM_A [get_bd_intf_pins bram_capture/BRAM_A] [get_bd_intf_pins bmg/BRAM_PORTB]
  connect_bd_intf_net -intf_net ps8_0_axi_periph_M06_AXI [get_bd_intf_pins S_AXI] [get_bd_intf_pins bram_ctrl/S_AXI]
  connect_bd_intf_net -intf_net usp_rf_data_converter_0_m20_axis [get_bd_intf_pins S_AXIS] [get_bd_intf_pins axis_dwidth_converter/S_AXIS]

  # Create port connections
  connect_bd_net -net Net1  [get_bd_pins m_axis_aclk] \
  [get_bd_pins bram_ctrl/s_axi_aclk] \
  [get_bd_pins axis_clock_converter/m_axis_aclk] \
  [get_bd_pins bram_capture/axis_aclk]
  connect_bd_net -net clk_wiz_adc1_clk_out1  [get_bd_pins s_axis_aclk] \
  [get_bd_pins axis_clock_converter/s_axis_aclk] \
  [get_bd_pins axis_dwidth_converter/aclk]
  connect_bd_net -net dw_aresetn_1  [get_bd_pins dw_aresetn] \
  [get_bd_pins axis_dwidth_converter/aresetn]
  connect_bd_net -net s_axi_aresetn_1  [get_bd_pins m_axis_aresetn] \
  [get_bd_pins bram_ctrl/s_axi_aresetn] \
  [get_bd_pins axis_clock_converter/m_axis_aresetn] \
  [get_bd_pins bram_capture/axis_resetn]
  connect_bd_net -net s_axi_aresetn_2  [get_bd_pins s_axis_aresetn] \
  [get_bd_pins axis_clock_converter/s_axis_aresetn]
  connect_bd_net -net trigger_1  [get_bd_pins trigger] \
  [get_bd_pins bram_capture/trigger]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: adc_30
proc create_hier_cell_adc_30 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_adc_30() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:aximm_rtl:1.0 S_AXI

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:axis_rtl:1.0 S_AXIS


  # Create pins
  create_bd_pin -dir I -type clk s_axis_aclk
  create_bd_pin -dir I -type rst s_axis_aresetn
  create_bd_pin -dir I -type rst dw_aresetn
  create_bd_pin -dir I -type clk m_axis_aclk
  create_bd_pin -dir I -type rst m_axis_aresetn
  create_bd_pin -dir I trigger

  # Create instance: bram_ctrl, and set properties
  set bram_ctrl [ create_bd_cell -type ip -vlnv xilinx.com:ip:axi_bram_ctrl:4.1 bram_ctrl ]
  set_property -dict [list \
    CONFIG.DATA_WIDTH {64} \
    CONFIG.READ_LATENCY {3} \
    CONFIG.SINGLE_PORT_BRAM {1} \
  ] $bram_ctrl


  # Create instance: axis_clock_converter, and set properties
  set axis_clock_converter [ create_bd_cell -type ip -vlnv xilinx.com:ip:axis_clock_converter:1.1 axis_clock_converter ]
  set_property CONFIG.IS_ACLK_ASYNC {1} $axis_clock_converter


  # Create instance: axis_dwidth_converter, and set properties
  set axis_dwidth_converter [ create_bd_cell -type ip -vlnv xilinx.com:ip:axis_dwidth_converter:1.1 axis_dwidth_converter ]
  set_property CONFIG.M_TDATA_NUM_BYTES {8} $axis_dwidth_converter


  # Create instance: bmg, and set properties
  set bmg [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 bmg ]
  set_property -dict [list \
    CONFIG.Memory_Type {True_Dual_Port_RAM} \
    CONFIG.PRIM_type_to_Implement {URAM} \
    CONFIG.Port_B_Clock {100} \
    CONFIG.Port_B_Enable_Rate {100} \
    CONFIG.Port_B_Write_Rate {50} \
    CONFIG.READ_LATENCY_A {3} \
    CONFIG.READ_LATENCY_B {3} \
    CONFIG.Use_RSTB_Pin {true} \
  ] $bmg


  # Create instance: bram_capture, and set properties
  set bram_capture [ create_bd_cell -type ip -vlnv StrathSDR:mts:bram_capture:1.0 bram_capture ]
  set_property -dict [list \
    CONFIG.DATAWIDTH {64} \
    CONFIG.MEM_SIZE_BYTES {16384} \
  ] $bram_capture


  set_property -dict [ list \
   CONFIG.MASTER_TYPE {BRAM_CTRL} \
 ] [get_bd_intf_pins $bram_capture/BRAM_A]

  # Create interface connections
  connect_bd_intf_net -intf_net axi_bram_ctrl_0_BRAM_PORTA [get_bd_intf_pins bram_ctrl/BRAM_PORTA] [get_bd_intf_pins bmg/BRAM_PORTA]
  connect_bd_intf_net -intf_net axis_clock_converter_M_AXIS [get_bd_intf_pins bram_capture/S_AXIS] [get_bd_intf_pins axis_clock_converter/M_AXIS]
  connect_bd_intf_net -intf_net axis_dwidth_converter_0_M_AXIS [get_bd_intf_pins axis_clock_converter/S_AXIS] [get_bd_intf_pins axis_dwidth_converter/M_AXIS]
  connect_bd_intf_net -intf_net bram_capture_0_BRAM_A [get_bd_intf_pins bram_capture/BRAM_A] [get_bd_intf_pins bmg/BRAM_PORTB]
  connect_bd_intf_net -intf_net ps8_0_axi_periph_M06_AXI [get_bd_intf_pins S_AXI] [get_bd_intf_pins bram_ctrl/S_AXI]
  connect_bd_intf_net -intf_net usp_rf_data_converter_0_m20_axis [get_bd_intf_pins S_AXIS] [get_bd_intf_pins axis_dwidth_converter/S_AXIS]

  # Create port connections
  connect_bd_net -net Net1  [get_bd_pins m_axis_aclk] \
  [get_bd_pins bram_ctrl/s_axi_aclk] \
  [get_bd_pins axis_clock_converter/m_axis_aclk] \
  [get_bd_pins bram_capture/axis_aclk]
  connect_bd_net -net clk_wiz_adc1_clk_out1  [get_bd_pins s_axis_aclk] \
  [get_bd_pins axis_clock_converter/s_axis_aclk] \
  [get_bd_pins axis_dwidth_converter/aclk]
  connect_bd_net -net dw_aresetn_1  [get_bd_pins dw_aresetn] \
  [get_bd_pins axis_dwidth_converter/aresetn]
  connect_bd_net -net s_axi_aresetn_1  [get_bd_pins m_axis_aresetn] \
  [get_bd_pins bram_ctrl/s_axi_aresetn] \
  [get_bd_pins axis_clock_converter/m_axis_aresetn] \
  [get_bd_pins bram_capture/axis_resetn]
  connect_bd_net -net s_axi_aresetn_2  [get_bd_pins s_axis_aresetn] \
  [get_bd_pins axis_clock_converter/s_axis_aresetn]
  connect_bd_net -net trigger_1  [get_bd_pins trigger] \
  [get_bd_pins bram_capture/trigger]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: adc_22
proc create_hier_cell_adc_22 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_adc_22() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:aximm_rtl:1.0 S_AXI

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:axis_rtl:1.0 S_AXIS


  # Create pins
  create_bd_pin -dir I -type clk s_axis_aclk
  create_bd_pin -dir I -type rst s_axis_aresetn
  create_bd_pin -dir I -type rst dw_aresetn
  create_bd_pin -dir I -type clk m_axis_aclk
  create_bd_pin -dir I -type rst m_axis_aresetn
  create_bd_pin -dir I trigger

  # Create instance: bram_ctrl, and set properties
  set bram_ctrl [ create_bd_cell -type ip -vlnv xilinx.com:ip:axi_bram_ctrl:4.1 bram_ctrl ]
  set_property -dict [list \
    CONFIG.DATA_WIDTH {64} \
    CONFIG.READ_LATENCY {3} \
    CONFIG.SINGLE_PORT_BRAM {1} \
  ] $bram_ctrl


  # Create instance: axis_clock_converter, and set properties
  set axis_clock_converter [ create_bd_cell -type ip -vlnv xilinx.com:ip:axis_clock_converter:1.1 axis_clock_converter ]
  set_property CONFIG.IS_ACLK_ASYNC {1} $axis_clock_converter


  # Create instance: axis_dwidth_converter, and set properties
  set axis_dwidth_converter [ create_bd_cell -type ip -vlnv xilinx.com:ip:axis_dwidth_converter:1.1 axis_dwidth_converter ]
  set_property CONFIG.M_TDATA_NUM_BYTES {8} $axis_dwidth_converter


  # Create instance: bmg, and set properties
  set bmg [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 bmg ]
  set_property -dict [list \
    CONFIG.Memory_Type {True_Dual_Port_RAM} \
    CONFIG.PRIM_type_to_Implement {URAM} \
    CONFIG.Port_B_Clock {100} \
    CONFIG.Port_B_Enable_Rate {100} \
    CONFIG.Port_B_Write_Rate {50} \
    CONFIG.READ_LATENCY_A {3} \
    CONFIG.READ_LATENCY_B {3} \
    CONFIG.Use_RSTB_Pin {true} \
  ] $bmg


  # Create instance: bram_capture, and set properties
  set bram_capture [ create_bd_cell -type ip -vlnv StrathSDR:mts:bram_capture:1.0 bram_capture ]
  set_property -dict [list \
    CONFIG.DATAWIDTH {64} \
    CONFIG.MEM_SIZE_BYTES {16384} \
  ] $bram_capture


  set_property -dict [ list \
   CONFIG.MASTER_TYPE {BRAM_CTRL} \
 ] [get_bd_intf_pins $bram_capture/BRAM_A]

  # Create interface connections
  connect_bd_intf_net -intf_net axi_bram_ctrl_0_BRAM_PORTA [get_bd_intf_pins bram_ctrl/BRAM_PORTA] [get_bd_intf_pins bmg/BRAM_PORTA]
  connect_bd_intf_net -intf_net axis_clock_converter_M_AXIS [get_bd_intf_pins bram_capture/S_AXIS] [get_bd_intf_pins axis_clock_converter/M_AXIS]
  connect_bd_intf_net -intf_net axis_dwidth_converter_0_M_AXIS [get_bd_intf_pins axis_clock_converter/S_AXIS] [get_bd_intf_pins axis_dwidth_converter/M_AXIS]
  connect_bd_intf_net -intf_net bram_capture_0_BRAM_A [get_bd_intf_pins bram_capture/BRAM_A] [get_bd_intf_pins bmg/BRAM_PORTB]
  connect_bd_intf_net -intf_net ps8_0_axi_periph_M06_AXI [get_bd_intf_pins S_AXI] [get_bd_intf_pins bram_ctrl/S_AXI]
  connect_bd_intf_net -intf_net usp_rf_data_converter_0_m20_axis [get_bd_intf_pins S_AXIS] [get_bd_intf_pins axis_dwidth_converter/S_AXIS]

  # Create port connections
  connect_bd_net -net Net1  [get_bd_pins m_axis_aclk] \
  [get_bd_pins bram_ctrl/s_axi_aclk] \
  [get_bd_pins axis_clock_converter/m_axis_aclk] \
  [get_bd_pins bram_capture/axis_aclk]
  connect_bd_net -net clk_wiz_adc1_clk_out1  [get_bd_pins s_axis_aclk] \
  [get_bd_pins axis_clock_converter/s_axis_aclk] \
  [get_bd_pins axis_dwidth_converter/aclk]
  connect_bd_net -net dw_aresetn_1  [get_bd_pins dw_aresetn] \
  [get_bd_pins axis_dwidth_converter/aresetn]
  connect_bd_net -net s_axi_aresetn_1  [get_bd_pins m_axis_aresetn] \
  [get_bd_pins bram_ctrl/s_axi_aresetn] \
  [get_bd_pins axis_clock_converter/m_axis_aresetn] \
  [get_bd_pins bram_capture/axis_resetn]
  connect_bd_net -net s_axi_aresetn_2  [get_bd_pins s_axis_aresetn] \
  [get_bd_pins axis_clock_converter/s_axis_aresetn]
  connect_bd_net -net trigger_1  [get_bd_pins trigger] \
  [get_bd_pins bram_capture/trigger]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: adc_10
proc create_hier_cell_adc_10 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_adc_10() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:aximm_rtl:1.0 S_AXI

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:axis_rtl:1.0 S_AXIS


  # Create pins
  create_bd_pin -dir I -type clk s_axis_aclk
  create_bd_pin -dir I -type rst s_axis_aresetn
  create_bd_pin -dir I -type rst dw_aresetn
  create_bd_pin -dir I -type clk m_axis_aclk
  create_bd_pin -dir I -type rst m_axis_aresetn
  create_bd_pin -dir I trigger

  # Create instance: bram_ctrl, and set properties
  set bram_ctrl [ create_bd_cell -type ip -vlnv xilinx.com:ip:axi_bram_ctrl:4.1 bram_ctrl ]
  set_property -dict [list \
    CONFIG.DATA_WIDTH {64} \
    CONFIG.READ_LATENCY {3} \
    CONFIG.SINGLE_PORT_BRAM {1} \
  ] $bram_ctrl


  # Create instance: axis_clock_converter, and set properties
  set axis_clock_converter [ create_bd_cell -type ip -vlnv xilinx.com:ip:axis_clock_converter:1.1 axis_clock_converter ]
  set_property CONFIG.IS_ACLK_ASYNC {1} $axis_clock_converter


  # Create instance: axis_dwidth_converter, and set properties
  set axis_dwidth_converter [ create_bd_cell -type ip -vlnv xilinx.com:ip:axis_dwidth_converter:1.1 axis_dwidth_converter ]
  set_property CONFIG.M_TDATA_NUM_BYTES {8} $axis_dwidth_converter


  # Create instance: bmg, and set properties
  set bmg [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 bmg ]
  set_property -dict [list \
    CONFIG.Memory_Type {True_Dual_Port_RAM} \
    CONFIG.PRIM_type_to_Implement {URAM} \
    CONFIG.Port_B_Clock {100} \
    CONFIG.Port_B_Enable_Rate {100} \
    CONFIG.Port_B_Write_Rate {50} \
    CONFIG.READ_LATENCY_A {3} \
    CONFIG.READ_LATENCY_B {3} \
    CONFIG.Use_RSTB_Pin {true} \
  ] $bmg


  # Create instance: bram_capture, and set properties
  set bram_capture [ create_bd_cell -type ip -vlnv StrathSDR:mts:bram_capture:1.0 bram_capture ]
  set_property -dict [list \
    CONFIG.DATAWIDTH {64} \
    CONFIG.MEM_SIZE_BYTES {16384} \
  ] $bram_capture


  set_property -dict [ list \
   CONFIG.MASTER_TYPE {BRAM_CTRL} \
 ] [get_bd_intf_pins $bram_capture/BRAM_A]

  # Create interface connections
  connect_bd_intf_net -intf_net axi_bram_ctrl_0_BRAM_PORTA [get_bd_intf_pins bram_ctrl/BRAM_PORTA] [get_bd_intf_pins bmg/BRAM_PORTA]
  connect_bd_intf_net -intf_net axis_clock_converter_M_AXIS [get_bd_intf_pins bram_capture/S_AXIS] [get_bd_intf_pins axis_clock_converter/M_AXIS]
  connect_bd_intf_net -intf_net axis_dwidth_converter_0_M_AXIS [get_bd_intf_pins axis_clock_converter/S_AXIS] [get_bd_intf_pins axis_dwidth_converter/M_AXIS]
  connect_bd_intf_net -intf_net bram_capture_0_BRAM_A [get_bd_intf_pins bram_capture/BRAM_A] [get_bd_intf_pins bmg/BRAM_PORTB]
  connect_bd_intf_net -intf_net ps8_0_axi_periph_M06_AXI [get_bd_intf_pins S_AXI] [get_bd_intf_pins bram_ctrl/S_AXI]
  connect_bd_intf_net -intf_net usp_rf_data_converter_0_m20_axis [get_bd_intf_pins S_AXIS] [get_bd_intf_pins axis_dwidth_converter/S_AXIS]

  # Create port connections
  connect_bd_net -net Net1  [get_bd_pins m_axis_aclk] \
  [get_bd_pins bram_ctrl/s_axi_aclk] \
  [get_bd_pins axis_clock_converter/m_axis_aclk] \
  [get_bd_pins bram_capture/axis_aclk]
  connect_bd_net -net clk_wiz_adc1_clk_out1  [get_bd_pins s_axis_aclk] \
  [get_bd_pins axis_clock_converter/s_axis_aclk] \
  [get_bd_pins axis_dwidth_converter/aclk]
  connect_bd_net -net dw_aresetn_1  [get_bd_pins dw_aresetn] \
  [get_bd_pins axis_dwidth_converter/aresetn]
  connect_bd_net -net s_axi_aresetn_1  [get_bd_pins m_axis_aresetn] \
  [get_bd_pins bram_ctrl/s_axi_aresetn] \
  [get_bd_pins axis_clock_converter/m_axis_aresetn] \
  [get_bd_pins bram_capture/axis_resetn]
  connect_bd_net -net s_axi_aresetn_2  [get_bd_pins s_axis_aresetn] \
  [get_bd_pins axis_clock_converter/s_axis_aresetn]
  connect_bd_net -net trigger_1  [get_bd_pins trigger] \
  [get_bd_pins bram_capture/trigger]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: adc_02
proc create_hier_cell_adc_02 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_adc_02() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:aximm_rtl:1.0 S_AXI

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:axis_rtl:1.0 S_AXIS


  # Create pins
  create_bd_pin -dir I -type clk s_axis_aclk
  create_bd_pin -dir I -type rst s_axis_aresetn
  create_bd_pin -dir I -type rst dw_aresetn
  create_bd_pin -dir I -type clk m_axis_aclk
  create_bd_pin -dir I -type rst m_axis_aresetn
  create_bd_pin -dir I trigger

  # Create instance: bram_ctrl, and set properties
  set bram_ctrl [ create_bd_cell -type ip -vlnv xilinx.com:ip:axi_bram_ctrl:4.1 bram_ctrl ]
  set_property -dict [list \
    CONFIG.DATA_WIDTH {64} \
    CONFIG.READ_LATENCY {3} \
    CONFIG.SINGLE_PORT_BRAM {1} \
  ] $bram_ctrl


  # Create instance: axis_clock_converter, and set properties
  set axis_clock_converter [ create_bd_cell -type ip -vlnv xilinx.com:ip:axis_clock_converter:1.1 axis_clock_converter ]
  set_property CONFIG.IS_ACLK_ASYNC {1} $axis_clock_converter


  # Create instance: axis_dwidth_converter, and set properties
  set axis_dwidth_converter [ create_bd_cell -type ip -vlnv xilinx.com:ip:axis_dwidth_converter:1.1 axis_dwidth_converter ]
  set_property CONFIG.M_TDATA_NUM_BYTES {8} $axis_dwidth_converter


  # Create instance: bmg, and set properties
  set bmg [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 bmg ]
  set_property -dict [list \
    CONFIG.Memory_Type {True_Dual_Port_RAM} \
    CONFIG.PRIM_type_to_Implement {URAM} \
    CONFIG.Port_B_Clock {100} \
    CONFIG.Port_B_Enable_Rate {100} \
    CONFIG.Port_B_Write_Rate {50} \
    CONFIG.READ_LATENCY_A {3} \
    CONFIG.READ_LATENCY_B {3} \
    CONFIG.Use_RSTB_Pin {true} \
  ] $bmg


  # Create instance: bram_capture, and set properties
  set bram_capture [ create_bd_cell -type ip -vlnv StrathSDR:mts:bram_capture:1.0 bram_capture ]
  set_property -dict [list \
    CONFIG.DATAWIDTH {64} \
    CONFIG.MEM_SIZE_BYTES {16384} \
  ] $bram_capture


  set_property -dict [ list \
   CONFIG.MASTER_TYPE {BRAM_CTRL} \
 ] [get_bd_intf_pins $bram_capture/BRAM_A]

  # Create interface connections
  connect_bd_intf_net -intf_net axi_bram_ctrl_0_BRAM_PORTA [get_bd_intf_pins bram_ctrl/BRAM_PORTA] [get_bd_intf_pins bmg/BRAM_PORTA]
  connect_bd_intf_net -intf_net axis_clock_converter_M_AXIS [get_bd_intf_pins bram_capture/S_AXIS] [get_bd_intf_pins axis_clock_converter/M_AXIS]
  connect_bd_intf_net -intf_net axis_dwidth_converter_0_M_AXIS [get_bd_intf_pins axis_clock_converter/S_AXIS] [get_bd_intf_pins axis_dwidth_converter/M_AXIS]
  connect_bd_intf_net -intf_net bram_capture_0_BRAM_A [get_bd_intf_pins bram_capture/BRAM_A] [get_bd_intf_pins bmg/BRAM_PORTB]
  connect_bd_intf_net -intf_net ps8_0_axi_periph_M06_AXI [get_bd_intf_pins S_AXI] [get_bd_intf_pins bram_ctrl/S_AXI]
  connect_bd_intf_net -intf_net usp_rf_data_converter_0_m20_axis [get_bd_intf_pins S_AXIS] [get_bd_intf_pins axis_dwidth_converter/S_AXIS]

  # Create port connections
  connect_bd_net -net Net1  [get_bd_pins m_axis_aclk] \
  [get_bd_pins bram_ctrl/s_axi_aclk] \
  [get_bd_pins axis_clock_converter/m_axis_aclk] \
  [get_bd_pins bram_capture/axis_aclk]
  connect_bd_net -net clk_wiz_adc1_clk_out1  [get_bd_pins s_axis_aclk] \
  [get_bd_pins axis_clock_converter/s_axis_aclk] \
  [get_bd_pins axis_dwidth_converter/aclk]
  connect_bd_net -net dw_aresetn_1  [get_bd_pins dw_aresetn] \
  [get_bd_pins axis_dwidth_converter/aresetn]
  connect_bd_net -net s_axi_aresetn_1  [get_bd_pins m_axis_aresetn] \
  [get_bd_pins bram_ctrl/s_axi_aresetn] \
  [get_bd_pins axis_clock_converter/m_axis_aresetn] \
  [get_bd_pins bram_capture/axis_resetn]
  connect_bd_net -net s_axi_aresetn_2  [get_bd_pins s_axis_aresetn] \
  [get_bd_pins axis_clock_converter/s_axis_aresetn]
  connect_bd_net -net trigger_1  [get_bd_pins trigger] \
  [get_bd_pins bram_capture/trigger]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: adc_12
proc create_hier_cell_adc_12 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_adc_12() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:aximm_rtl:1.0 S_AXI

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:axis_rtl:1.0 S_AXIS


  # Create pins
  create_bd_pin -dir I -type clk s_axis_aclk
  create_bd_pin -dir I -type rst s_axis_aresetn
  create_bd_pin -dir I -type rst dw_aresetn
  create_bd_pin -dir I -type clk m_axis_aclk
  create_bd_pin -dir I -type rst m_axis_aresetn
  create_bd_pin -dir I trigger

  # Create instance: bram_ctrl, and set properties
  set bram_ctrl [ create_bd_cell -type ip -vlnv xilinx.com:ip:axi_bram_ctrl:4.1 bram_ctrl ]
  set_property -dict [list \
    CONFIG.DATA_WIDTH {64} \
    CONFIG.READ_LATENCY {3} \
    CONFIG.SINGLE_PORT_BRAM {1} \
  ] $bram_ctrl


  # Create instance: axis_clock_converter, and set properties
  set axis_clock_converter [ create_bd_cell -type ip -vlnv xilinx.com:ip:axis_clock_converter:1.1 axis_clock_converter ]
  set_property CONFIG.IS_ACLK_ASYNC {1} $axis_clock_converter


  # Create instance: axis_dwidth_converter, and set properties
  set axis_dwidth_converter [ create_bd_cell -type ip -vlnv xilinx.com:ip:axis_dwidth_converter:1.1 axis_dwidth_converter ]
  set_property CONFIG.M_TDATA_NUM_BYTES {8} $axis_dwidth_converter


  # Create instance: bmg, and set properties
  set bmg [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 bmg ]
  set_property -dict [list \
    CONFIG.Memory_Type {True_Dual_Port_RAM} \
    CONFIG.PRIM_type_to_Implement {URAM} \
    CONFIG.Port_B_Clock {100} \
    CONFIG.Port_B_Enable_Rate {100} \
    CONFIG.Port_B_Write_Rate {50} \
    CONFIG.READ_LATENCY_A {3} \
    CONFIG.READ_LATENCY_B {3} \
    CONFIG.Use_RSTB_Pin {true} \
  ] $bmg


  # Create instance: bram_capture, and set properties
  set bram_capture [ create_bd_cell -type ip -vlnv StrathSDR:mts:bram_capture:1.0 bram_capture ]
  set_property -dict [list \
    CONFIG.DATAWIDTH {64} \
    CONFIG.MEM_SIZE_BYTES {16384} \
  ] $bram_capture


  set_property -dict [ list \
   CONFIG.MASTER_TYPE {BRAM_CTRL} \
 ] [get_bd_intf_pins $bram_capture/BRAM_A]

  # Create interface connections
  connect_bd_intf_net -intf_net axi_bram_ctrl_0_BRAM_PORTA [get_bd_intf_pins bram_ctrl/BRAM_PORTA] [get_bd_intf_pins bmg/BRAM_PORTA]
  connect_bd_intf_net -intf_net axis_clock_converter_M_AXIS [get_bd_intf_pins bram_capture/S_AXIS] [get_bd_intf_pins axis_clock_converter/M_AXIS]
  connect_bd_intf_net -intf_net axis_dwidth_converter_0_M_AXIS [get_bd_intf_pins axis_clock_converter/S_AXIS] [get_bd_intf_pins axis_dwidth_converter/M_AXIS]
  connect_bd_intf_net -intf_net bram_capture_0_BRAM_A [get_bd_intf_pins bram_capture/BRAM_A] [get_bd_intf_pins bmg/BRAM_PORTB]
  connect_bd_intf_net -intf_net ps8_0_axi_periph_M06_AXI [get_bd_intf_pins S_AXI] [get_bd_intf_pins bram_ctrl/S_AXI]
  connect_bd_intf_net -intf_net usp_rf_data_converter_0_m20_axis [get_bd_intf_pins S_AXIS] [get_bd_intf_pins axis_dwidth_converter/S_AXIS]

  # Create port connections
  connect_bd_net -net Net1  [get_bd_pins m_axis_aclk] \
  [get_bd_pins bram_ctrl/s_axi_aclk] \
  [get_bd_pins axis_clock_converter/m_axis_aclk] \
  [get_bd_pins bram_capture/axis_aclk]
  connect_bd_net -net clk_wiz_adc1_clk_out1  [get_bd_pins s_axis_aclk] \
  [get_bd_pins axis_clock_converter/s_axis_aclk] \
  [get_bd_pins axis_dwidth_converter/aclk]
  connect_bd_net -net dw_aresetn_1  [get_bd_pins dw_aresetn] \
  [get_bd_pins axis_dwidth_converter/aresetn]
  connect_bd_net -net s_axi_aresetn_1  [get_bd_pins m_axis_aresetn] \
  [get_bd_pins bram_ctrl/s_axi_aresetn] \
  [get_bd_pins axis_clock_converter/m_axis_aresetn] \
  [get_bd_pins bram_capture/axis_resetn]
  connect_bd_net -net s_axi_aresetn_2  [get_bd_pins s_axis_aresetn] \
  [get_bd_pins axis_clock_converter/s_axis_aresetn]
  connect_bd_net -net trigger_1  [get_bd_pins trigger] \
  [get_bd_pins bram_capture/trigger]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: adc_00
proc create_hier_cell_adc_00 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_adc_00() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:aximm_rtl:1.0 S_AXI

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:axis_rtl:1.0 S_AXIS


  # Create pins
  create_bd_pin -dir I -type clk s_axis_aclk
  create_bd_pin -dir I -type rst s_axis_aresetn
  create_bd_pin -dir I -type rst dw_aresetn
  create_bd_pin -dir I -type clk m_axis_aclk
  create_bd_pin -dir I -type rst m_axis_aresetn
  create_bd_pin -dir I trigger

  # Create instance: bram_ctrl, and set properties
  set bram_ctrl [ create_bd_cell -type ip -vlnv xilinx.com:ip:axi_bram_ctrl:4.1 bram_ctrl ]
  set_property -dict [list \
    CONFIG.DATA_WIDTH {64} \
    CONFIG.READ_LATENCY {3} \
    CONFIG.SINGLE_PORT_BRAM {1} \
  ] $bram_ctrl


  # Create instance: axis_clock_converter, and set properties
  set axis_clock_converter [ create_bd_cell -type ip -vlnv xilinx.com:ip:axis_clock_converter:1.1 axis_clock_converter ]
  set_property CONFIG.IS_ACLK_ASYNC {1} $axis_clock_converter


  # Create instance: axis_dwidth_converter, and set properties
  set axis_dwidth_converter [ create_bd_cell -type ip -vlnv xilinx.com:ip:axis_dwidth_converter:1.1 axis_dwidth_converter ]
  set_property CONFIG.M_TDATA_NUM_BYTES {8} $axis_dwidth_converter


  # Create instance: bmg, and set properties
  set bmg [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 bmg ]
  set_property -dict [list \
    CONFIG.Memory_Type {True_Dual_Port_RAM} \
    CONFIG.PRIM_type_to_Implement {URAM} \
    CONFIG.Port_B_Clock {100} \
    CONFIG.Port_B_Enable_Rate {100} \
    CONFIG.Port_B_Write_Rate {50} \
    CONFIG.READ_LATENCY_A {3} \
    CONFIG.READ_LATENCY_B {3} \
    CONFIG.Use_RSTB_Pin {true} \
  ] $bmg


  # Create instance: bram_capture, and set properties
  set bram_capture [ create_bd_cell -type ip -vlnv StrathSDR:mts:bram_capture:1.0 bram_capture ]
  set_property -dict [list \
    CONFIG.DATAWIDTH {64} \
    CONFIG.MEM_SIZE_BYTES {16384} \
  ] $bram_capture


  set_property -dict [ list \
   CONFIG.MASTER_TYPE {BRAM_CTRL} \
 ] [get_bd_intf_pins $bram_capture/BRAM_A]

  # Create interface connections
  connect_bd_intf_net -intf_net axi_bram_ctrl_0_BRAM_PORTA [get_bd_intf_pins bram_ctrl/BRAM_PORTA] [get_bd_intf_pins bmg/BRAM_PORTA]
  connect_bd_intf_net -intf_net axis_clock_converter_M_AXIS [get_bd_intf_pins bram_capture/S_AXIS] [get_bd_intf_pins axis_clock_converter/M_AXIS]
  connect_bd_intf_net -intf_net axis_dwidth_converter_0_M_AXIS [get_bd_intf_pins axis_clock_converter/S_AXIS] [get_bd_intf_pins axis_dwidth_converter/M_AXIS]
  connect_bd_intf_net -intf_net bram_capture_0_BRAM_A [get_bd_intf_pins bram_capture/BRAM_A] [get_bd_intf_pins bmg/BRAM_PORTB]
  connect_bd_intf_net -intf_net ps8_0_axi_periph_M06_AXI [get_bd_intf_pins S_AXI] [get_bd_intf_pins bram_ctrl/S_AXI]
  connect_bd_intf_net -intf_net usp_rf_data_converter_0_m20_axis [get_bd_intf_pins S_AXIS] [get_bd_intf_pins axis_dwidth_converter/S_AXIS]

  # Create port connections
  connect_bd_net -net Net1  [get_bd_pins m_axis_aclk] \
  [get_bd_pins bram_ctrl/s_axi_aclk] \
  [get_bd_pins axis_clock_converter/m_axis_aclk] \
  [get_bd_pins bram_capture/axis_aclk]
  connect_bd_net -net clk_wiz_adc1_clk_out1  [get_bd_pins s_axis_aclk] \
  [get_bd_pins axis_clock_converter/s_axis_aclk] \
  [get_bd_pins axis_dwidth_converter/aclk]
  connect_bd_net -net dw_aresetn_1  [get_bd_pins dw_aresetn] \
  [get_bd_pins axis_dwidth_converter/aresetn]
  connect_bd_net -net s_axi_aresetn_1  [get_bd_pins m_axis_aresetn] \
  [get_bd_pins bram_ctrl/s_axi_aresetn] \
  [get_bd_pins axis_clock_converter/m_axis_aresetn] \
  [get_bd_pins bram_capture/axis_resetn]
  connect_bd_net -net s_axi_aresetn_2  [get_bd_pins s_axis_aresetn] \
  [get_bd_pins axis_clock_converter/s_axis_aresetn]
  connect_bd_net -net trigger_1  [get_bd_pins trigger] \
  [get_bd_pins bram_capture/trigger]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: signal_capture
proc create_hier_cell_signal_capture { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_signal_capture() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:aximm_rtl:1.0 S_AXI

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:axis_rtl:1.0 AXIS_ADC_00

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:axis_rtl:1.0 AXIS_ADC_02

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:axis_rtl:1.0 AXIS_ADC_10

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:axis_rtl:1.0 AXIS_ADC_12

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:axis_rtl:1.0 AXIS_ADC_20

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:axis_rtl:1.0 AXIS_ADC_22

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:axis_rtl:1.0 AXIS_ADC_30

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:axis_rtl:1.0 AXIS_ADC_32


  # Create pins
  create_bd_pin -dir I -type clk s_axis_aclk
  create_bd_pin -dir I -type rst s_axis_aresetn
  create_bd_pin -dir I -type clk m_axis_aclk
  create_bd_pin -dir I -type rst m_axis_aresetn

  # Create instance: adc_00
  create_hier_cell_adc_00 $hier_obj adc_00

  # Create instance: smartconnect, and set properties
  set smartconnect [ create_bd_cell -type ip -vlnv xilinx.com:ip:smartconnect:1.0 smartconnect ]
  set_property -dict [list \
    CONFIG.NUM_MI {9} \
    CONFIG.NUM_SI {1} \
  ] $smartconnect


  # Create instance: adc_12
  create_hier_cell_adc_12 $hier_obj adc_12

  # Create instance: adc_02
  create_hier_cell_adc_02 $hier_obj adc_02

  # Create instance: adc_10
  create_hier_cell_adc_10 $hier_obj adc_10

  # Create instance: signal_capture_trigger, and set properties
  set signal_capture_trigger [ create_bd_cell -type ip -vlnv xilinx.com:ip:axi_gpio:2.0 signal_capture_trigger ]
  set_property -dict [list \
    CONFIG.C_ALL_OUTPUTS {1} \
    CONFIG.C_ALL_OUTPUTS_2 {1} \
    CONFIG.C_DOUT_DEFAULT_2 {0x00000001} \
    CONFIG.C_GPIO2_WIDTH {1} \
    CONFIG.C_GPIO_WIDTH {1} \
    CONFIG.C_IS_DUAL {1} \
  ] $signal_capture_trigger


  # Create instance: capture_dw_reset, and set properties
  set capture_dw_reset [ create_bd_cell -type ip -vlnv xilinx.com:ip:proc_sys_reset:5.0 capture_dw_reset ]
  set_property CONFIG.C_EXT_RST_WIDTH {4} $capture_dw_reset


  # Create instance: adc_22
  create_hier_cell_adc_22 $hier_obj adc_22

  # Create instance: adc_30
  create_hier_cell_adc_30 $hier_obj adc_30

  # Create instance: adc_32
  create_hier_cell_adc_32 $hier_obj adc_32

  # Create instance: adc_20
  create_hier_cell_adc_20 $hier_obj adc_20

  # Create interface connections
  connect_bd_intf_net -intf_net Conn1 [get_bd_intf_pins smartconnect/S00_AXI] [get_bd_intf_pins S_AXI]
  connect_bd_intf_net -intf_net Conn2 [get_bd_intf_pins adc_00/S_AXIS] [get_bd_intf_pins AXIS_ADC_00]
  connect_bd_intf_net -intf_net Conn3 [get_bd_intf_pins adc_02/S_AXIS] [get_bd_intf_pins AXIS_ADC_02]
  connect_bd_intf_net -intf_net Conn4 [get_bd_intf_pins adc_10/S_AXIS] [get_bd_intf_pins AXIS_ADC_10]
  connect_bd_intf_net -intf_net Conn5 [get_bd_intf_pins adc_12/S_AXIS] [get_bd_intf_pins AXIS_ADC_12]
  connect_bd_intf_net -intf_net Conn6 [get_bd_intf_pins adc_20/S_AXIS] [get_bd_intf_pins AXIS_ADC_20]
  connect_bd_intf_net -intf_net Conn7 [get_bd_intf_pins adc_22/S_AXIS] [get_bd_intf_pins AXIS_ADC_22]
  connect_bd_intf_net -intf_net Conn8 [get_bd_intf_pins adc_30/S_AXIS] [get_bd_intf_pins AXIS_ADC_30]
  connect_bd_intf_net -intf_net Conn9 [get_bd_intf_pins adc_32/S_AXIS] [get_bd_intf_pins AXIS_ADC_32]
  connect_bd_intf_net -intf_net S_AXI_1 [get_bd_intf_pins adc_12/S_AXI] [get_bd_intf_pins smartconnect/M03_AXI]
  connect_bd_intf_net -intf_net smartconnect_M00_AXI [get_bd_intf_pins smartconnect/M00_AXI] [get_bd_intf_pins adc_00/S_AXI]
  connect_bd_intf_net -intf_net smartconnect_M01_AXI [get_bd_intf_pins smartconnect/M01_AXI] [get_bd_intf_pins adc_02/S_AXI]
  connect_bd_intf_net -intf_net smartconnect_M02_AXI [get_bd_intf_pins smartconnect/M02_AXI] [get_bd_intf_pins adc_10/S_AXI]
  connect_bd_intf_net -intf_net smartconnect_M04_AXI [get_bd_intf_pins smartconnect/M04_AXI] [get_bd_intf_pins adc_20/S_AXI]
  connect_bd_intf_net -intf_net smartconnect_M05_AXI [get_bd_intf_pins smartconnect/M05_AXI] [get_bd_intf_pins adc_22/S_AXI]
  connect_bd_intf_net -intf_net smartconnect_M06_AXI [get_bd_intf_pins smartconnect/M06_AXI] [get_bd_intf_pins adc_30/S_AXI]
  connect_bd_intf_net -intf_net smartconnect_M07_AXI [get_bd_intf_pins smartconnect/M07_AXI] [get_bd_intf_pins adc_32/S_AXI]
  connect_bd_intf_net -intf_net smartconnect_M08_AXI [get_bd_intf_pins signal_capture_trigger/S_AXI] [get_bd_intf_pins smartconnect/M08_AXI]

  # Create port connections
  connect_bd_net -net aresetn_1  [get_bd_pins s_axis_aresetn] \
  [get_bd_pins adc_00/s_axis_aresetn] \
  [get_bd_pins adc_02/s_axis_aresetn] \
  [get_bd_pins adc_10/s_axis_aresetn] \
  [get_bd_pins adc_12/s_axis_aresetn] \
  [get_bd_pins adc_22/s_axis_aresetn] \
  [get_bd_pins adc_30/s_axis_aresetn] \
  [get_bd_pins adc_32/s_axis_aresetn] \
  [get_bd_pins adc_20/s_axis_aresetn] \
  [get_bd_pins capture_dw_reset/dcm_locked]
  connect_bd_net -net capture_dw_aresetn  [get_bd_pins capture_dw_reset/peripheral_aresetn] \
  [get_bd_pins adc_00/dw_aresetn] \
  [get_bd_pins adc_02/dw_aresetn] \
  [get_bd_pins adc_10/dw_aresetn] \
  [get_bd_pins adc_12/dw_aresetn] \
  [get_bd_pins adc_20/dw_aresetn] \
  [get_bd_pins adc_22/dw_aresetn] \
  [get_bd_pins adc_30/dw_aresetn] \
  [get_bd_pins adc_32/dw_aresetn]
  connect_bd_net -net capture_reset_gpio  [get_bd_pins signal_capture_trigger/gpio2_io_o] \
  [get_bd_pins capture_dw_reset/ext_reset_in]
  connect_bd_net -net s_axi_aclk_1  [get_bd_pins m_axis_aclk] \
  [get_bd_pins adc_00/m_axis_aclk] \
  [get_bd_pins adc_12/m_axis_aclk] \
  [get_bd_pins adc_10/m_axis_aclk] \
  [get_bd_pins adc_02/m_axis_aclk] \
  [get_bd_pins smartconnect/aclk] \
  [get_bd_pins signal_capture_trigger/s_axi_aclk] \
  [get_bd_pins adc_22/m_axis_aclk] \
  [get_bd_pins adc_30/m_axis_aclk] \
  [get_bd_pins adc_32/m_axis_aclk] \
  [get_bd_pins adc_20/m_axis_aclk]
  connect_bd_net -net s_axi_aresetn_1  [get_bd_pins m_axis_aresetn] \
  [get_bd_pins adc_00/m_axis_aresetn] \
  [get_bd_pins adc_02/m_axis_aresetn] \
  [get_bd_pins adc_10/m_axis_aresetn] \
  [get_bd_pins adc_12/m_axis_aresetn] \
  [get_bd_pins smartconnect/aresetn] \
  [get_bd_pins signal_capture_trigger/s_axi_aresetn] \
  [get_bd_pins adc_22/m_axis_aresetn] \
  [get_bd_pins adc_30/m_axis_aresetn] \
  [get_bd_pins adc_32/m_axis_aresetn] \
  [get_bd_pins adc_20/m_axis_aresetn]
  connect_bd_net -net s_axis_aclk_1  [get_bd_pins s_axis_aclk] \
  [get_bd_pins adc_00/s_axis_aclk] \
  [get_bd_pins adc_10/s_axis_aclk] \
  [get_bd_pins adc_12/s_axis_aclk] \
  [get_bd_pins adc_02/s_axis_aclk] \
  [get_bd_pins adc_22/s_axis_aclk] \
  [get_bd_pins adc_30/s_axis_aclk] \
  [get_bd_pins adc_32/s_axis_aclk] \
  [get_bd_pins adc_20/s_axis_aclk] \
  [get_bd_pins capture_dw_reset/slowest_sync_clk]
  connect_bd_net -net trig_cap_1  [get_bd_pins signal_capture_trigger/gpio_io_o] \
  [get_bd_pins adc_00/trigger] \
  [get_bd_pins adc_02/trigger] \
  [get_bd_pins adc_10/trigger] \
  [get_bd_pins adc_12/trigger] \
  [get_bd_pins adc_22/trigger] \
  [get_bd_pins adc_30/trigger] \
  [get_bd_pins adc_32/trigger] \
  [get_bd_pins adc_20/trigger]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: signal_player
proc create_hier_cell_signal_player { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_signal_player() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:aximm_rtl:1.0 S_AXI

  create_bd_intf_pin -mode Master -vlnv xilinx.com:interface:axis_rtl:1.0 AXIS_DAC_00

  create_bd_intf_pin -mode Master -vlnv xilinx.com:interface:axis_rtl:1.0 AXIS_DAC_01

  create_bd_intf_pin -mode Master -vlnv xilinx.com:interface:axis_rtl:1.0 AXIS_DAC_02

  create_bd_intf_pin -mode Master -vlnv xilinx.com:interface:axis_rtl:1.0 AXIS_DAC_03

  create_bd_intf_pin -mode Master -vlnv xilinx.com:interface:axis_rtl:1.0 AXIS_DAC_10

  create_bd_intf_pin -mode Master -vlnv xilinx.com:interface:axis_rtl:1.0 AXIS_DAC_11

  create_bd_intf_pin -mode Master -vlnv xilinx.com:interface:axis_rtl:1.0 AXIS_DAC_12

  create_bd_intf_pin -mode Master -vlnv xilinx.com:interface:axis_rtl:1.0 AXIS_DAC_13


  # Create pins
  create_bd_pin -dir I -type clk s_axis_aclk
  create_bd_pin -dir I -type rst s_axis_aresetn
  create_bd_pin -dir I -type clk m_axis_aclk
  create_bd_pin -dir I -type rst m_axis_aresetn

  # Create instance: bram_ctrl, and set properties
  set bram_ctrl [ create_bd_cell -type ip -vlnv xilinx.com:ip:axi_bram_ctrl:4.1 bram_ctrl ]
  set_property -dict [list \
    CONFIG.DATA_WIDTH {64} \
    CONFIG.READ_LATENCY {3} \
    CONFIG.SINGLE_PORT_BRAM {1} \
  ] $bram_ctrl


  # Create instance: axis_clock_converter, and set properties
  set axis_clock_converter [ create_bd_cell -type ip -vlnv xilinx.com:ip:axis_clock_converter:1.1 axis_clock_converter ]
  set_property CONFIG.IS_ACLK_ASYNC {1} $axis_clock_converter


  # Create instance: axis_dwidth_converter, and set properties
  set axis_dwidth_converter [ create_bd_cell -type ip -vlnv xilinx.com:ip:axis_dwidth_converter:1.1 axis_dwidth_converter ]
  set_property CONFIG.M_TDATA_NUM_BYTES {4} $axis_dwidth_converter


  # Create instance: axis_register_slice, and set properties
  set axis_register_slice [ create_bd_cell -type ip -vlnv xilinx.com:ip:axis_register_slice:1.1 axis_register_slice ]
  set_property CONFIG.REG_CONFIG {8} $axis_register_slice


  # Create instance: bmg, and set properties
  set bmg [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 bmg ]
  set_property -dict [list \
    CONFIG.Memory_Type {True_Dual_Port_RAM} \
    CONFIG.PRIM_type_to_Implement {URAM} \
    CONFIG.Port_B_Clock {100} \
    CONFIG.Port_B_Enable_Rate {100} \
    CONFIG.Port_B_Write_Rate {50} \
    CONFIG.READ_LATENCY_A {3} \
    CONFIG.READ_LATENCY_B {3} \
    CONFIG.Use_RSTB_Pin {true} \
  ] $bmg


  # Create instance: bram_player, and set properties
  set bram_player [ create_bd_cell -type ip -vlnv StrathSDR:mts:bram_player:1.0 bram_player ]
  set_property -dict [list \
    CONFIG.DATAWIDTH {64} \
    CONFIG.MEM_SIZE_BYTES {16384} \
  ] $bram_player


  set_property -dict [ list \
   CONFIG.MASTER_TYPE {BRAM_CTRL} \
 ] [get_bd_intf_pins $bram_player/BRAM_A]

  # Create instance: gpio_enable, and set properties
  set gpio_enable [ create_bd_cell -type ip -vlnv xilinx.com:ip:axi_gpio:2.0 gpio_enable ]
  set_property -dict [list \
    CONFIG.C_ALL_OUTPUTS {1} \
    CONFIG.C_GPIO_WIDTH {1} \
  ] $gpio_enable


  # Create instance: smartconnect_0, and set properties
  set smartconnect_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:smartconnect:1.0 smartconnect_0 ]
  set_property -dict [list \
    CONFIG.NUM_MI {2} \
    CONFIG.NUM_SI {1} \
  ] $smartconnect_0


  # Create instance: axis_broadcaster, and set properties
  set axis_broadcaster [ create_bd_cell -type ip -vlnv xilinx.com:ip:axis_broadcaster:1.1 axis_broadcaster ]
  set_property -dict [list \
    CONFIG.HAS_TKEEP {0} \
    CONFIG.HAS_TLAST {0} \
    CONFIG.HAS_TREADY {1} \
    CONFIG.HAS_TSTRB {0} \
    CONFIG.M_TDATA_NUM_BYTES {4} \
    CONFIG.M_TUSER_WIDTH {0} \
    CONFIG.NUM_MI {8} \
    CONFIG.S_TDATA_NUM_BYTES {4} \
    CONFIG.S_TUSER_WIDTH {0} \
    CONFIG.TDEST_WIDTH {0} \
    CONFIG.TID_WIDTH {0} \
  ] $axis_broadcaster


  # Create interface connections
  connect_bd_intf_net -intf_net Conn1 [get_bd_intf_pins axis_broadcaster/M00_AXIS] [get_bd_intf_pins AXIS_DAC_00]
  connect_bd_intf_net -intf_net Conn2 [get_bd_intf_pins axis_broadcaster/M01_AXIS] [get_bd_intf_pins AXIS_DAC_01]
  connect_bd_intf_net -intf_net Conn3 [get_bd_intf_pins axis_broadcaster/M02_AXIS] [get_bd_intf_pins AXIS_DAC_02]
  connect_bd_intf_net -intf_net Conn4 [get_bd_intf_pins axis_broadcaster/M03_AXIS] [get_bd_intf_pins AXIS_DAC_03]
  connect_bd_intf_net -intf_net Conn5 [get_bd_intf_pins axis_broadcaster/M04_AXIS] [get_bd_intf_pins AXIS_DAC_10]
  connect_bd_intf_net -intf_net Conn6 [get_bd_intf_pins axis_broadcaster/M05_AXIS] [get_bd_intf_pins AXIS_DAC_11]
  connect_bd_intf_net -intf_net Conn7 [get_bd_intf_pins axis_broadcaster/M06_AXIS] [get_bd_intf_pins AXIS_DAC_12]
  connect_bd_intf_net -intf_net Conn8 [get_bd_intf_pins axis_broadcaster/M07_AXIS] [get_bd_intf_pins AXIS_DAC_13]
  connect_bd_intf_net -intf_net S_AXI_1 [get_bd_intf_pins S_AXI] [get_bd_intf_pins smartconnect_0/S00_AXI]
  connect_bd_intf_net -intf_net axi_bram_ctrl_0_BRAM_PORTA [get_bd_intf_pins bram_ctrl/BRAM_PORTA] [get_bd_intf_pins bmg/BRAM_PORTA]
  connect_bd_intf_net -intf_net axis_clock_converter_0_M_AXIS [get_bd_intf_pins axis_clock_converter/M_AXIS] [get_bd_intf_pins axis_dwidth_converter/S_AXIS]
  connect_bd_intf_net -intf_net axis_dwidth_converter_0_M_AXIS [get_bd_intf_pins axis_dwidth_converter/M_AXIS] [get_bd_intf_pins axis_register_slice/S_AXIS]
  connect_bd_intf_net -intf_net axis_register_slice_M_AXIS [get_bd_intf_pins axis_register_slice/M_AXIS] [get_bd_intf_pins axis_broadcaster/S_AXIS]
  connect_bd_intf_net -intf_net bram_player_BRAM_A [get_bd_intf_pins bram_player/BRAM_A] [get_bd_intf_pins bmg/BRAM_PORTB]
  connect_bd_intf_net -intf_net bram_player_M_AXIS [get_bd_intf_pins bram_player/M_AXIS] [get_bd_intf_pins axis_clock_converter/S_AXIS]
  connect_bd_intf_net -intf_net smartconnect_0_M00_AXI [get_bd_intf_pins smartconnect_0/M00_AXI] [get_bd_intf_pins bram_ctrl/S_AXI]
  connect_bd_intf_net -intf_net smartconnect_0_M01_AXI [get_bd_intf_pins smartconnect_0/M01_AXI] [get_bd_intf_pins gpio_enable/S_AXI]

  # Create port connections
  connect_bd_net -net Net  [get_bd_pins m_axis_aresetn] \
  [get_bd_pins axis_clock_converter/m_axis_aresetn] \
  [get_bd_pins axis_dwidth_converter/aresetn] \
  [get_bd_pins axis_register_slice/aresetn] \
  [get_bd_pins axis_broadcaster/aresetn]
  connect_bd_net -net Net1  [get_bd_pins s_axis_aclk] \
  [get_bd_pins bram_ctrl/s_axi_aclk] \
  [get_bd_pins axis_clock_converter/s_axis_aclk] \
  [get_bd_pins bram_player/axis_aclk] \
  [get_bd_pins gpio_enable/s_axi_aclk] \
  [get_bd_pins smartconnect_0/aclk]
  connect_bd_net -net Net2  [get_bd_pins s_axis_aresetn] \
  [get_bd_pins bram_ctrl/s_axi_aresetn] \
  [get_bd_pins axis_clock_converter/s_axis_aresetn] \
  [get_bd_pins bram_player/axis_resetn] \
  [get_bd_pins gpio_enable/s_axi_aresetn] \
  [get_bd_pins smartconnect_0/aresetn]
  connect_bd_net -net clk_wiz_adc1_clk_out1  [get_bd_pins m_axis_aclk] \
  [get_bd_pins axis_clock_converter/m_axis_aclk] \
  [get_bd_pins axis_dwidth_converter/aclk] \
  [get_bd_pins axis_register_slice/aclk] \
  [get_bd_pins axis_broadcaster/aclk]
  connect_bd_net -net gpio_enable_gpio_io_o  [get_bd_pins gpio_enable/gpio_io_o] \
  [get_bd_pins bram_player/enable]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: sysref_capture
proc create_hier_cell_sysref_capture { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_sysref_capture() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:aximm_rtl:1.0 S_AXI_LITE

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:diff_clock_rtl:1.0 pl_clk

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:diff_clock_rtl:1.0 pl_sysref


  # Create pins
  create_bd_pin -dir O -from 0 -to 0 user_sysref
  create_bd_pin -dir O -type clk user_clk
  create_bd_pin -dir I -type rst s_axi_resetn
  create_bd_pin -dir O -from 0 -to 0 -type rst user_aresetn
  create_bd_pin -dir O -type intr irq
  create_bd_pin -dir I -type clk s_axi_aclk

  # Create instance: clkwiz, and set properties
  set clkwiz [ create_bd_cell -type ip -vlnv xilinx.com:ip:clk_wiz:6.0 clkwiz ]
  set_property -dict [list \
    CONFIG.PRIM_IN_FREQ {122.88} \
    CONFIG.CLKOUT1_REQUESTED_OUT_FREQ {384.0} \
    CONFIG.CLKOUT1_DRIVES {Buffer} \
    CONFIG.CLKOUT1_MATCHED_ROUTING {true} \
    CONFIG.USE_PHASE_ALIGNMENT {true} \
    CONFIG.USE_DYN_RECONFIG {false} \
    CONFIG.ENABLE_CLOCK_MONITOR {true} \
    CONFIG.USE_RESET {true} \
  ] $clkwiz


  # Create instance: proc_sys_reset_384M, and set properties
  set proc_sys_reset_384M [ create_bd_cell -type ip -vlnv xilinx.com:ip:proc_sys_reset:5.0 proc_sys_reset_384M ]

  # Create instance: synch_sysref, and set properties
  set synch_sysref [ create_bd_cell -type ip -vlnv xilinx.com:ip:xpm_cdc_gen:1.0 synch_sysref ]
  set_property -dict [list \
    CONFIG.CDC_TYPE {xpm_cdc_single} \
    CONFIG.DEST_SYNC_FF {2} \
    CONFIG.INIT_SYNC_FF {true} \
  ] $synch_sysref


  # Create instance: ibufds_pl_clk, and set properties
  set ibufds_pl_clk [ create_bd_cell -type ip -vlnv xilinx.com:ip:util_ds_buf:2.2 ibufds_pl_clk ]

  # Create instance: ibufds_pl_sysref, and set properties
  set ibufds_pl_sysref [ create_bd_cell -type ip -vlnv xilinx.com:ip:util_ds_buf:2.2 ibufds_pl_sysref ]

  # Create instance: bufg_pl_clk, and set properties
  set bufg_pl_clk [ create_bd_cell -type ip -vlnv xilinx.com:ip:util_ds_buf:2.2 bufg_pl_clk ]
  set_property CONFIG.C_BUF_TYPE {BUFG} $bufg_pl_clk


  # Create interface connections
  connect_bd_intf_net -intf_net Conn1 [get_bd_intf_pins ibufds_pl_clk/CLK_IN_D] [get_bd_intf_pins pl_clk]
  connect_bd_intf_net -intf_net Conn2 [get_bd_intf_pins ibufds_pl_sysref/CLK_IN_D] [get_bd_intf_pins pl_sysref]
  connect_bd_intf_net -intf_net control_interconnect_M07_AXI [get_bd_intf_pins S_AXI_LITE] [get_bd_intf_pins clkwiz/s_axi_lite]

  # Create port connections
  connect_bd_net -net MTSclkwiz_interrupt  [get_bd_pins clkwiz/interrupt] \
  [get_bd_pins irq]
  connect_bd_net -net RFingressReset_peripheral_aresetn  [get_bd_pins proc_sys_reset_384M/peripheral_aresetn] \
  [get_bd_pins user_aresetn]
  connect_bd_net -net clk_wiz_0_clk_out1  [get_bd_pins clkwiz/clk_out1] \
  [get_bd_pins user_clk] \
  [get_bd_pins proc_sys_reset_384M/slowest_sync_clk] \
  [get_bd_pins synch_sysref/dest_clk]
  connect_bd_net -net clk_wiz_0_locked  [get_bd_pins clkwiz/locked] \
  [get_bd_pins proc_sys_reset_384M/dcm_locked]
  connect_bd_net -net ibufds_pl_sysref_IBUF_OUT  [get_bd_pins ibufds_pl_sysref/IBUF_OUT] \
  [get_bd_pins synch_sysref/src_in]
  connect_bd_net -net pl_clk_ibufds_IBUF_OUT  [get_bd_pins ibufds_pl_clk/IBUF_OUT] \
  [get_bd_pins bufg_pl_clk/BUFG_I]
  connect_bd_net -net proc_sys_reset_0_peripheral_aresetn  [get_bd_pins s_axi_resetn] \
  [get_bd_pins clkwiz/s_axi_aresetn] \
  [get_bd_pins proc_sys_reset_384M/ext_reset_in]
  connect_bd_net -net synch_sysref_dest_out  [get_bd_pins synch_sysref/dest_out] \
  [get_bd_pins user_sysref]
  connect_bd_net -net util_ds_buf_0_BUFG_O  [get_bd_pins bufg_pl_clk/BUFG_O] \
  [get_bd_pins clkwiz/clk_in1] \
  [get_bd_pins synch_sysref/src_clk]
  connect_bd_net -net zynq_ultra_ps_e_0_pl_clk0  [get_bd_pins s_axi_aclk] \
  [get_bd_pins clkwiz/s_axi_aclk] \
  [get_bd_pins clkwiz/ref_clk]

  # Restore current instance
  current_bd_instance $oldCurInst
}


# Procedure to create entire design; Provide argument to make
# procedure reusable. If parentCell is "", will use root.
proc create_root_design { parentCell } {

  variable script_folder
  variable design_name

  if { $parentCell eq "" } {
     set parentCell [get_bd_cells /]
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj


  # Create interface ports
  set vin0_01 [ create_bd_intf_port -mode Slave -vlnv xilinx.com:interface:diff_analog_io_rtl:1.0 vin0_01 ]

  set vin0_23 [ create_bd_intf_port -mode Slave -vlnv xilinx.com:interface:diff_analog_io_rtl:1.0 vin0_23 ]

  set vin1_01 [ create_bd_intf_port -mode Slave -vlnv xilinx.com:interface:diff_analog_io_rtl:1.0 vin1_01 ]

  set vin2_01 [ create_bd_intf_port -mode Slave -vlnv xilinx.com:interface:diff_analog_io_rtl:1.0 vin2_01 ]

  set vin2_23 [ create_bd_intf_port -mode Slave -vlnv xilinx.com:interface:diff_analog_io_rtl:1.0 vin2_23 ]

  set vout00 [ create_bd_intf_port -mode Master -vlnv xilinx.com:interface:diff_analog_io_rtl:1.0 vout00 ]

  set vout02 [ create_bd_intf_port -mode Master -vlnv xilinx.com:interface:diff_analog_io_rtl:1.0 vout02 ]

  set vout10 [ create_bd_intf_port -mode Master -vlnv xilinx.com:interface:diff_analog_io_rtl:1.0 vout10 ]

  set vin1_23 [ create_bd_intf_port -mode Slave -vlnv xilinx.com:interface:diff_analog_io_rtl:1.0 vin1_23 ]

  set vin3_01 [ create_bd_intf_port -mode Slave -vlnv xilinx.com:interface:diff_analog_io_rtl:1.0 vin3_01 ]

  set vin3_23 [ create_bd_intf_port -mode Slave -vlnv xilinx.com:interface:diff_analog_io_rtl:1.0 vin3_23 ]

  set vout01 [ create_bd_intf_port -mode Master -vlnv xilinx.com:interface:diff_analog_io_rtl:1.0 vout01 ]

  set vout03 [ create_bd_intf_port -mode Master -vlnv xilinx.com:interface:diff_analog_io_rtl:1.0 vout03 ]

  set vout11 [ create_bd_intf_port -mode Master -vlnv xilinx.com:interface:diff_analog_io_rtl:1.0 vout11 ]

  set vout12 [ create_bd_intf_port -mode Master -vlnv xilinx.com:interface:diff_analog_io_rtl:1.0 vout12 ]

  set vout13 [ create_bd_intf_port -mode Master -vlnv xilinx.com:interface:diff_analog_io_rtl:1.0 vout13 ]

  set pl_clk [ create_bd_intf_port -mode Slave -vlnv xilinx.com:interface:diff_clock_rtl:1.0 pl_clk ]
  set_property -dict [ list \
   CONFIG.FREQ_HZ {122880000} \
   ] $pl_clk

  set pl_sysref [ create_bd_intf_port -mode Slave -vlnv xilinx.com:interface:diff_clock_rtl:1.0 pl_sysref ]
  set_property -dict [ list \
   CONFIG.FREQ_HZ {7680000} \
   ] $pl_sysref

  # Independent converter reference clocks supplied by the three onboard LMX2594s.
  foreach clock {adc0_clk adc1_clk adc2_clk adc3_clk dac0_clk dac1_clk} {
    set port [create_bd_intf_port -mode Slave -vlnv xilinx.com:interface:diff_clock_rtl:1.0 $clock]
    set_property CONFIG.FREQ_HZ {204800000} $port
  }

  set sysref_in [ create_bd_intf_port -mode Slave -vlnv xilinx.com:display_usp_rf_data_converter:diff_pins_rtl:1.0 sysref_in ]


  # Create ports

  # Create instance: sysref_capture
  create_hier_cell_sysref_capture [current_bd_instance .] sysref_capture

  # Create instance: signal_player
  create_hier_cell_signal_player [current_bd_instance .] signal_player

  # Create instance: irq_concat, and set properties
  set irq_concat [ create_bd_cell -type ip -vlnv xilinx.com:ip:xlconcat:2.1 irq_concat ]
  set_property CONFIG.NUM_PORTS {2} $irq_concat


  # Create instance: zynq_ultra_ps_e_0, and set properties
  set zynq_ultra_ps_e_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:zynq_ultra_ps_e:3.5 zynq_ultra_ps_e_0 ]
  apply_bd_automation -rule xilinx.com:bd_rule:zynq_ultra_ps_e -config {apply_board_preset "1"} $zynq_ultra_ps_e_0
  set_property -dict [list \
    CONFIG.PSU__USE__M_AXI_GP0 {1} \
    CONFIG.PSU__USE__M_AXI_GP1 {1} \
    CONFIG.PSU__MAXIGP0__DATA_WIDTH {32} \
    CONFIG.PSU__MAXIGP1__DATA_WIDTH {32} \
    CONFIG.PSU__USE__IRQ0 {1} \
    CONFIG.PSU__FPGA_PL0_ENABLE {1} \
    CONFIG.PSU__CRL_APB__PL0_REF_CTRL__FREQMHZ {100} \
  ] $zynq_ultra_ps_e_0


  # Create instance: proc_sys_reset, and set properties
  set proc_sys_reset [ create_bd_cell -type ip -vlnv xilinx.com:ip:proc_sys_reset:5.0 proc_sys_reset ]

  # Create instance: smartconnect_hpm1, and set properties
  set smartconnect_hpm1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:smartconnect:1.0 smartconnect_hpm1 ]
  set_property -dict [list \
    CONFIG.NUM_MI {2} \
    CONFIG.NUM_SI {1} \
  ] $smartconnect_hpm1


  # Create instance: smartconnect_hpm0, and set properties
  set smartconnect_hpm0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:smartconnect:1.0 smartconnect_hpm0 ]
  set_property -dict [list \
    CONFIG.NUM_MI {3} \
    CONFIG.NUM_SI {1} \
  ] $smartconnect_hpm0


  # Create instance: axi_intc, and set properties
  set axi_intc [ create_bd_cell -type ip -vlnv xilinx.com:ip:axi_intc:4.1 axi_intc ]
  set_property CONFIG.C_IRQ_CONNECTION {1} $axi_intc


  # Create instance: signal_capture
  create_hier_cell_signal_capture [current_bd_instance .] signal_capture

  # Create instance: rfdc, and set properties
  set rfdc [ create_bd_cell -type ip -vlnv xilinx.com:ip:usp_rf_data_converter:2.6 rfdc ]
  # Each Gen1 tile uses its own PLL; there is no inter-tile clock forwarding.
  # Enable all physical channels before configuring their datapaths.
  set_property -dict [list \
    CONFIG.ADC_Slice00_Enable {true} \
    CONFIG.ADC_Slice02_Enable {true} \
    CONFIG.ADC_Slice10_Enable {true} \
    CONFIG.ADC_Slice12_Enable {true} \
    CONFIG.ADC_Slice20_Enable {true} \
    CONFIG.ADC_Slice22_Enable {true} \
    CONFIG.ADC_Slice30_Enable {true} \
    CONFIG.ADC_Slice32_Enable {true} \
    CONFIG.DAC_Slice00_Enable {true} \
    CONFIG.DAC_Slice01_Enable {true} \
    CONFIG.DAC_Slice02_Enable {true} \
    CONFIG.DAC_Slice03_Enable {true} \
    CONFIG.DAC_Slice10_Enable {true} \
    CONFIG.DAC_Slice11_Enable {true} \
    CONFIG.DAC_Slice12_Enable {true} \
    CONFIG.DAC_Slice13_Enable {true} \
  ] $rfdc

  # Configure independent tile PLLs and the stream interfaces.
  set_property -dict [list \
    CONFIG.Axiclk_Freq {100.0} \
    CONFIG.RF_Analyzer {1} \
    CONFIG.ADC0_Clock_Source {0} \
    CONFIG.ADC0_PLL_Enable {true} \
    CONFIG.ADC0_Refclk_Freq {204.800} \
    CONFIG.ADC0_Sampling_Rate {3.072} \
    CONFIG.ADC0_Outclk_Freq {192.000} \
    CONFIG.ADC0_Fabric_Freq {384.000} \
    CONFIG.ADC1_Clock_Source {1} \
    CONFIG.ADC1_PLL_Enable {true} \
    CONFIG.ADC1_Refclk_Freq {204.800} \
    CONFIG.ADC1_Sampling_Rate {3.072} \
    CONFIG.ADC1_Outclk_Freq {192.000} \
    CONFIG.ADC1_Fabric_Freq {384.000} \
    CONFIG.ADC2_Clock_Source {2} \
    CONFIG.ADC2_PLL_Enable {true} \
    CONFIG.ADC2_Refclk_Freq {204.800} \
    CONFIG.ADC2_Sampling_Rate {3.072} \
    CONFIG.ADC2_Outclk_Freq {192.000} \
    CONFIG.ADC2_Fabric_Freq {384.000} \
    CONFIG.ADC3_Clock_Source {3} \
    CONFIG.ADC3_PLL_Enable {true} \
    CONFIG.ADC3_Refclk_Freq {204.800} \
    CONFIG.ADC3_Sampling_Rate {3.072} \
    CONFIG.ADC3_Outclk_Freq {192.000} \
    CONFIG.ADC3_Fabric_Freq {384.000} \
    CONFIG.ADC_Data_Width00 {1} \
    CONFIG.ADC_Mixer_Type00 {2} \
    CONFIG.ADC_Mixer_Mode00 {0} \
    CONFIG.ADC_NCO_Freq00 {0.0} \
    CONFIG.ADC_Decimation_Mode00 {8} \
    CONFIG.ADC_Data_Type00 {1} \
    CONFIG.ADC_Data_Width02 {1} \
    CONFIG.ADC_Mixer_Type02 {2} \
    CONFIG.ADC_Mixer_Mode02 {0} \
    CONFIG.ADC_NCO_Freq02 {0.0} \
    CONFIG.ADC_Decimation_Mode02 {8} \
    CONFIG.ADC_Data_Type02 {1} \
    CONFIG.ADC_Data_Width10 {1} \
    CONFIG.ADC_Mixer_Type10 {2} \
    CONFIG.ADC_Mixer_Mode10 {0} \
    CONFIG.ADC_NCO_Freq10 {0.0} \
    CONFIG.ADC_Decimation_Mode10 {8} \
    CONFIG.ADC_Data_Type10 {1} \
    CONFIG.ADC_Data_Width12 {1} \
    CONFIG.ADC_Mixer_Type12 {2} \
    CONFIG.ADC_Mixer_Mode12 {0} \
    CONFIG.ADC_NCO_Freq12 {0.0} \
    CONFIG.ADC_Decimation_Mode12 {8} \
    CONFIG.ADC_Data_Type12 {1} \
    CONFIG.ADC_Data_Width20 {1} \
    CONFIG.ADC_Mixer_Type20 {2} \
    CONFIG.ADC_Mixer_Mode20 {0} \
    CONFIG.ADC_NCO_Freq20 {0.0} \
    CONFIG.ADC_Decimation_Mode20 {8} \
    CONFIG.ADC_Data_Type20 {1} \
    CONFIG.ADC_Data_Width22 {1} \
    CONFIG.ADC_Mixer_Type22 {2} \
    CONFIG.ADC_Mixer_Mode22 {0} \
    CONFIG.ADC_NCO_Freq22 {0.0} \
    CONFIG.ADC_Decimation_Mode22 {8} \
    CONFIG.ADC_Data_Type22 {1} \
    CONFIG.ADC_Data_Width30 {1} \
    CONFIG.ADC_Mixer_Type30 {2} \
    CONFIG.ADC_Mixer_Mode30 {0} \
    CONFIG.ADC_NCO_Freq30 {0.0} \
    CONFIG.ADC_Decimation_Mode30 {8} \
    CONFIG.ADC_Data_Type30 {1} \
    CONFIG.ADC_Data_Width32 {1} \
    CONFIG.ADC_Mixer_Type32 {2} \
    CONFIG.ADC_Mixer_Mode32 {0} \
    CONFIG.ADC_NCO_Freq32 {0.0} \
    CONFIG.ADC_Decimation_Mode32 {8} \
    CONFIG.ADC_Data_Type32 {1} \
    CONFIG.DAC0_Clock_Source {4} \
    CONFIG.DAC0_PLL_Enable {true} \
    CONFIG.DAC0_Refclk_Freq {204.800} \
    CONFIG.DAC0_Sampling_Rate {3.072} \
    CONFIG.DAC0_Outclk_Freq {192.000} \
    CONFIG.DAC0_Fabric_Freq {384.000} \
    CONFIG.DAC1_Clock_Source {5} \
    CONFIG.DAC1_PLL_Enable {true} \
    CONFIG.DAC1_Refclk_Freq {204.800} \
    CONFIG.DAC1_Sampling_Rate {3.072} \
    CONFIG.DAC1_Outclk_Freq {192.000} \
    CONFIG.DAC1_Fabric_Freq {384.000} \
    CONFIG.DAC_Data_Width00 {2} \
    CONFIG.DAC_Mixer_Type00 {2} \
    CONFIG.DAC_Mixer_Mode00 {0} \
    CONFIG.DAC_NCO_Freq00 {0.0} \
    CONFIG.DAC_Interpolation_Mode00 {8} \
    CONFIG.DAC_Data_Width01 {2} \
    CONFIG.DAC_Mixer_Type01 {2} \
    CONFIG.DAC_Mixer_Mode01 {0} \
    CONFIG.DAC_NCO_Freq01 {0.0} \
    CONFIG.DAC_Interpolation_Mode01 {8} \
    CONFIG.DAC_Data_Width02 {2} \
    CONFIG.DAC_Mixer_Type02 {2} \
    CONFIG.DAC_Mixer_Mode02 {0} \
    CONFIG.DAC_NCO_Freq02 {0.0} \
    CONFIG.DAC_Interpolation_Mode02 {8} \
    CONFIG.DAC_Data_Width03 {2} \
    CONFIG.DAC_Mixer_Type03 {2} \
    CONFIG.DAC_Mixer_Mode03 {0} \
    CONFIG.DAC_NCO_Freq03 {0.0} \
    CONFIG.DAC_Interpolation_Mode03 {8} \
    CONFIG.DAC_Data_Width10 {2} \
    CONFIG.DAC_Mixer_Type10 {2} \
    CONFIG.DAC_Mixer_Mode10 {0} \
    CONFIG.DAC_NCO_Freq10 {0.0} \
    CONFIG.DAC_Interpolation_Mode10 {8} \
    CONFIG.DAC_Data_Width11 {2} \
    CONFIG.DAC_Mixer_Type11 {2} \
    CONFIG.DAC_Mixer_Mode11 {0} \
    CONFIG.DAC_NCO_Freq11 {0.0} \
    CONFIG.DAC_Interpolation_Mode11 {8} \
    CONFIG.DAC_Data_Width12 {2} \
    CONFIG.DAC_Mixer_Type12 {2} \
    CONFIG.DAC_Mixer_Mode12 {0} \
    CONFIG.DAC_NCO_Freq12 {0.0} \
    CONFIG.DAC_Interpolation_Mode12 {8} \
    CONFIG.DAC_Data_Width13 {2} \
    CONFIG.DAC_Mixer_Type13 {2} \
    CONFIG.DAC_Mixer_Mode13 {0} \
    CONFIG.DAC_NCO_Freq13 {0.0} \
    CONFIG.DAC_Interpolation_Mode13 {8} \
    CONFIG.DAC_Data_Type00 {1} \
    CONFIG.DAC_Data_Type01 {1} \
    CONFIG.DAC_Data_Type02 {1} \
    CONFIG.DAC_Data_Type03 {1} \
    CONFIG.DAC_Data_Type10 {1} \
    CONFIG.DAC_Data_Type11 {1} \
    CONFIG.DAC_Data_Type12 {1} \
    CONFIG.DAC_Data_Type13 {1} \
  ] $rfdc

  # Enable MTS after the converter tiles have been enabled.
  set_property -dict [list \
    CONFIG.PL_Clock_Freq {384.0} \
    CONFIG.ADC0_Multi_Tile_Sync {true} \
    CONFIG.ADC1_Multi_Tile_Sync {true} \
    CONFIG.ADC2_Multi_Tile_Sync {true} \
    CONFIG.ADC3_Multi_Tile_Sync {true} \
    CONFIG.DAC0_Multi_Tile_Sync {true} \
    CONFIG.DAC1_Multi_Tile_Sync {true} \
  ] $rfdc


  # Create instance: axis_combiner, and set properties
  set axis_combiner [ create_bd_cell -type ip -vlnv strathsdr.org:RFSoC:rfsoc_axis_combiner:1.0 axis_combiner ]
  set_property -dict [list \
    CONFIG.C_ENABLE_M10_AXIS {true} \
    CONFIG.C_ENABLE_M12_AXIS {true} \
    CONFIG.C_ENABLE_M30_AXIS {true} \
    CONFIG.C_ENABLE_M32_AXIS {true} \
  ] $axis_combiner


  # Create instance: clkwiz_192, and set properties
  set clkwiz_192 [ create_bd_cell -type ip -vlnv xilinx.com:ip:clk_wiz:6.0 clkwiz_192 ]
  set_property -dict [list \
    CONFIG.PRIM_IN_FREQ {384.0} \
    CONFIG.CLKOUT1_REQUESTED_OUT_FREQ {192.0} \
    CONFIG.CLK_OUT1_PORT {clk_192} \
    CONFIG.CLKOUT1_DRIVES {Buffer} \
    CONFIG.USE_PHASE_ALIGNMENT {true} \
    CONFIG.USE_RESET {true} \
    CONFIG.RESET_TYPE {ACTIVE_LOW} \
    CONFIG.RESET_PORT {resetn} \
  ] $clkwiz_192


  # Create instance: proc_sys_reset_192M, and set properties
  set proc_sys_reset_192M [ create_bd_cell -type ip -vlnv xilinx.com:ip:proc_sys_reset:5.0 proc_sys_reset_192M ]

  # Create interface connections
  foreach clock {adc0_clk adc1_clk adc2_clk adc3_clk dac0_clk dac1_clk} {
    connect_bd_intf_net [get_bd_intf_ports $clock] [get_bd_intf_pins rfdc/$clock]
  }
  connect_bd_intf_net -intf_net axis_combiner_m00_axis [get_bd_intf_pins axis_combiner/m00_axis] [get_bd_intf_pins signal_capture/AXIS_ADC_00]
  connect_bd_intf_net -intf_net axis_combiner_m02_axis [get_bd_intf_pins axis_combiner/m02_axis] [get_bd_intf_pins signal_capture/AXIS_ADC_02]
  connect_bd_intf_net -intf_net axis_combiner_m10_axis [get_bd_intf_pins axis_combiner/m10_axis] [get_bd_intf_pins signal_capture/AXIS_ADC_10]
  connect_bd_intf_net -intf_net axis_combiner_m12_axis [get_bd_intf_pins axis_combiner/m12_axis] [get_bd_intf_pins signal_capture/AXIS_ADC_12]
  connect_bd_intf_net -intf_net axis_combiner_m20_axis [get_bd_intf_pins axis_combiner/m20_axis] [get_bd_intf_pins signal_capture/AXIS_ADC_20]
  connect_bd_intf_net -intf_net axis_combiner_m22_axis [get_bd_intf_pins axis_combiner/m22_axis] [get_bd_intf_pins signal_capture/AXIS_ADC_22]
  connect_bd_intf_net -intf_net axis_combiner_m30_axis [get_bd_intf_pins axis_combiner/m30_axis] [get_bd_intf_pins signal_capture/AXIS_ADC_30]
  connect_bd_intf_net -intf_net axis_combiner_m32_axis [get_bd_intf_pins axis_combiner/m32_axis] [get_bd_intf_pins signal_capture/AXIS_ADC_32]
  connect_bd_intf_net -intf_net pl_clk_1 [get_bd_intf_ports pl_clk] [get_bd_intf_pins sysref_capture/pl_clk]
  connect_bd_intf_net -intf_net pl_sysref_1 [get_bd_intf_ports pl_sysref] [get_bd_intf_pins sysref_capture/pl_sysref]
  connect_bd_intf_net -intf_net rfdc_m00_axis [get_bd_intf_pins rfdc/m00_axis] [get_bd_intf_pins axis_combiner/s00_axis]
  connect_bd_intf_net -intf_net rfdc_m01_axis [get_bd_intf_pins rfdc/m01_axis] [get_bd_intf_pins axis_combiner/s01_axis]
  connect_bd_intf_net -intf_net rfdc_m02_axis [get_bd_intf_pins rfdc/m02_axis] [get_bd_intf_pins axis_combiner/s02_axis]
  connect_bd_intf_net -intf_net rfdc_m03_axis [get_bd_intf_pins rfdc/m03_axis] [get_bd_intf_pins axis_combiner/s03_axis]
  connect_bd_intf_net -intf_net rfdc_m10_axis [get_bd_intf_pins axis_combiner/s10_axis] [get_bd_intf_pins rfdc/m10_axis]
  connect_bd_intf_net -intf_net rfdc_m11_axis [get_bd_intf_pins rfdc/m11_axis] [get_bd_intf_pins axis_combiner/s11_axis]
  connect_bd_intf_net -intf_net rfdc_m12_axis [get_bd_intf_pins axis_combiner/s12_axis] [get_bd_intf_pins rfdc/m12_axis]
  connect_bd_intf_net -intf_net rfdc_m13_axis [get_bd_intf_pins rfdc/m13_axis] [get_bd_intf_pins axis_combiner/s13_axis]
  connect_bd_intf_net -intf_net rfdc_m20_axis [get_bd_intf_pins rfdc/m20_axis] [get_bd_intf_pins axis_combiner/s20_axis]
  connect_bd_intf_net -intf_net rfdc_m21_axis [get_bd_intf_pins rfdc/m21_axis] [get_bd_intf_pins axis_combiner/s21_axis]
  connect_bd_intf_net -intf_net rfdc_m22_axis [get_bd_intf_pins rfdc/m22_axis] [get_bd_intf_pins axis_combiner/s22_axis]
  connect_bd_intf_net -intf_net rfdc_m23_axis [get_bd_intf_pins rfdc/m23_axis] [get_bd_intf_pins axis_combiner/s23_axis]
  connect_bd_intf_net -intf_net rfdc_m30_axis [get_bd_intf_pins rfdc/m30_axis] [get_bd_intf_pins axis_combiner/s30_axis]
  connect_bd_intf_net -intf_net rfdc_m31_axis [get_bd_intf_pins rfdc/m31_axis] [get_bd_intf_pins axis_combiner/s31_axis]
  connect_bd_intf_net -intf_net rfdc_m32_axis [get_bd_intf_pins rfdc/m32_axis] [get_bd_intf_pins axis_combiner/s32_axis]
  connect_bd_intf_net -intf_net rfdc_m33_axis [get_bd_intf_pins axis_combiner/s33_axis] [get_bd_intf_pins rfdc/m33_axis]
  connect_bd_intf_net -intf_net rfdc_vout00 [get_bd_intf_ports vout00] [get_bd_intf_pins rfdc/vout00]
  connect_bd_intf_net -intf_net rfdc_vout01 [get_bd_intf_ports vout01] [get_bd_intf_pins rfdc/vout01]
  connect_bd_intf_net -intf_net rfdc_vout02 [get_bd_intf_ports vout02] [get_bd_intf_pins rfdc/vout02]
  connect_bd_intf_net -intf_net rfdc_vout03 [get_bd_intf_ports vout03] [get_bd_intf_pins rfdc/vout03]
  connect_bd_intf_net -intf_net rfdc_vout10 [get_bd_intf_ports vout10] [get_bd_intf_pins rfdc/vout10]
  connect_bd_intf_net -intf_net rfdc_vout11 [get_bd_intf_ports vout11] [get_bd_intf_pins rfdc/vout11]
  connect_bd_intf_net -intf_net rfdc_vout12 [get_bd_intf_ports vout12] [get_bd_intf_pins rfdc/vout12]
  connect_bd_intf_net -intf_net rfdc_vout13 [get_bd_intf_ports vout13] [get_bd_intf_pins rfdc/vout13]
  connect_bd_intf_net -intf_net signal_player_M00_AXIS [get_bd_intf_pins rfdc/s00_axis] [get_bd_intf_pins signal_player/AXIS_DAC_00]
  connect_bd_intf_net -intf_net signal_player_M01_AXIS [get_bd_intf_pins rfdc/s01_axis] [get_bd_intf_pins signal_player/AXIS_DAC_01]
  connect_bd_intf_net -intf_net signal_player_M02_AXIS [get_bd_intf_pins rfdc/s02_axis] [get_bd_intf_pins signal_player/AXIS_DAC_02]
  connect_bd_intf_net -intf_net signal_player_M03_AXIS [get_bd_intf_pins rfdc/s03_axis] [get_bd_intf_pins signal_player/AXIS_DAC_03]
  connect_bd_intf_net -intf_net signal_player_M04_AXIS [get_bd_intf_pins rfdc/s10_axis] [get_bd_intf_pins signal_player/AXIS_DAC_10]
  connect_bd_intf_net -intf_net signal_player_M05_AXIS [get_bd_intf_pins rfdc/s11_axis] [get_bd_intf_pins signal_player/AXIS_DAC_11]
  connect_bd_intf_net -intf_net signal_player_M06_AXIS [get_bd_intf_pins rfdc/s12_axis] [get_bd_intf_pins signal_player/AXIS_DAC_12]
  connect_bd_intf_net -intf_net signal_player_M07_AXIS [get_bd_intf_pins rfdc/s13_axis] [get_bd_intf_pins signal_player/AXIS_DAC_13]
  connect_bd_intf_net -intf_net smartconnect_0_M01_AXI1 [get_bd_intf_pins smartconnect_hpm0/M01_AXI] [get_bd_intf_pins axi_intc/s_axi]
  connect_bd_intf_net -intf_net smartconnect_hpm0_M00_AXI [get_bd_intf_pins smartconnect_hpm0/M00_AXI] [get_bd_intf_pins rfdc/s_axi]
  connect_bd_intf_net -intf_net smartconnect_hpm0_M02_AXI [get_bd_intf_pins smartconnect_hpm0/M02_AXI] [get_bd_intf_pins sysref_capture/S_AXI_LITE]
  connect_bd_intf_net -intf_net smartconnect_hpm1_M00_AXI [get_bd_intf_pins smartconnect_hpm1/M00_AXI] [get_bd_intf_pins signal_capture/S_AXI]
  connect_bd_intf_net -intf_net smartconnect_hpm1_M01_AXI [get_bd_intf_pins smartconnect_hpm1/M01_AXI] [get_bd_intf_pins signal_player/S_AXI]
  connect_bd_intf_net -intf_net sysref_in_1 [get_bd_intf_ports sysref_in] [get_bd_intf_pins rfdc/sysref_in]
  connect_bd_intf_net -intf_net vin0_01_1 [get_bd_intf_ports vin0_01] [get_bd_intf_pins rfdc/vin0_01]
  connect_bd_intf_net -intf_net vin0_23_1 [get_bd_intf_ports vin0_23] [get_bd_intf_pins rfdc/vin0_23]
  connect_bd_intf_net -intf_net vin1_01_1 [get_bd_intf_ports vin1_01] [get_bd_intf_pins rfdc/vin1_01]
  connect_bd_intf_net -intf_net vin1_23_1 [get_bd_intf_ports vin1_23] [get_bd_intf_pins rfdc/vin1_23]
  connect_bd_intf_net -intf_net vin2_01_1 [get_bd_intf_ports vin2_01] [get_bd_intf_pins rfdc/vin2_01]
  connect_bd_intf_net -intf_net vin2_23_1 [get_bd_intf_ports vin2_23] [get_bd_intf_pins rfdc/vin2_23]
  connect_bd_intf_net -intf_net vin3_01_1 [get_bd_intf_ports vin3_01] [get_bd_intf_pins rfdc/vin3_01]
  connect_bd_intf_net -intf_net vin3_23_1 [get_bd_intf_ports vin3_23] [get_bd_intf_pins rfdc/vin3_23]
  connect_bd_intf_net -intf_net zynq_ultra_ps_e_0_M_AXI_HPM0_FPD [get_bd_intf_pins smartconnect_hpm0/S00_AXI] [get_bd_intf_pins zynq_ultra_ps_e_0/M_AXI_HPM0_FPD]
  connect_bd_intf_net -intf_net zynq_ultra_ps_e_0_M_AXI_HPM1_FPD [get_bd_intf_pins zynq_ultra_ps_e_0/M_AXI_HPM1_FPD] [get_bd_intf_pins smartconnect_hpm1/S00_AXI]

  # Create port connections
  connect_bd_net -net RFegressReset_peripheral_aresetn  [get_bd_pins proc_sys_reset_192M/peripheral_aresetn] \
  [get_bd_pins smartconnect_hpm1/aresetn] \
  [get_bd_pins signal_capture/m_axis_aresetn] \
  [get_bd_pins signal_player/s_axis_aresetn]
  connect_bd_net -net RFingressReset_peripheral_aresetn  [get_bd_pins sysref_capture/user_aresetn] \
  [get_bd_pins signal_capture/s_axis_aresetn] \
  [get_bd_pins signal_player/m_axis_aresetn] \
  [get_bd_pins rfdc/m1_axis_aresetn] \
  [get_bd_pins rfdc/m2_axis_aresetn] \
  [get_bd_pins rfdc/m3_axis_aresetn] \
  [get_bd_pins rfdc/s0_axis_aresetn] \
  [get_bd_pins rfdc/s1_axis_aresetn] \
  [get_bd_pins axis_combiner/s0_axis_aresetn] \
  [get_bd_pins axis_combiner/s2_axis_aresetn] \
  [get_bd_pins rfdc/m0_axis_aresetn] \
  [get_bd_pins axis_combiner/s1_axis_aresetn] \
  [get_bd_pins axis_combiner/s3_axis_aresetn] \
  [get_bd_pins clkwiz_192/resetn]
  connect_bd_net -net axi_intc_0_irq  [get_bd_pins axi_intc/irq] \
  [get_bd_pins zynq_ultra_ps_e_0/pl_ps_irq0]
  connect_bd_net -net clk_wiz_0_clk_out1  [get_bd_pins sysref_capture/user_clk] \
  [get_bd_pins signal_capture/s_axis_aclk] \
  [get_bd_pins signal_player/m_axis_aclk] \
  [get_bd_pins rfdc/m1_axis_aclk] \
  [get_bd_pins rfdc/m2_axis_aclk] \
  [get_bd_pins rfdc/m3_axis_aclk] \
  [get_bd_pins rfdc/s0_axis_aclk] \
  [get_bd_pins rfdc/s1_axis_aclk] \
  [get_bd_pins axis_combiner/s0_axis_aclk] \
  [get_bd_pins axis_combiner/s2_axis_aclk] \
  [get_bd_pins rfdc/m0_axis_aclk] \
  [get_bd_pins axis_combiner/s1_axis_aclk] \
  [get_bd_pins axis_combiner/s3_axis_aclk] \
  [get_bd_pins clkwiz_192/clk_in1]
  connect_bd_net -net clk_wiz_adc0_clk_out2  [get_bd_pins clkwiz_192/clk_192] \
  [get_bd_pins zynq_ultra_ps_e_0/maxihpm1_fpd_aclk] \
  [get_bd_pins smartconnect_hpm1/aclk] \
  [get_bd_pins signal_capture/m_axis_aclk] \
  [get_bd_pins signal_player/s_axis_aclk] \
  [get_bd_pins proc_sys_reset_192M/slowest_sync_clk]
  connect_bd_net -net clkwiz_192_locked  [get_bd_pins clkwiz_192/locked] \
  [get_bd_pins proc_sys_reset_192M/dcm_locked]
  connect_bd_net -net clocktreeMTS_user_sysref  [get_bd_pins sysref_capture/user_sysref] \
  [get_bd_pins rfdc/user_sysref_dac] \
  [get_bd_pins rfdc/user_sysref_adc]
  connect_bd_net -net clocktree_irq  [get_bd_pins sysref_capture/irq] \
  [get_bd_pins irq_concat/In0]
  connect_bd_net -net proc_sys_reset_0_peripheral_aresetn  [get_bd_pins proc_sys_reset/peripheral_aresetn] \
  [get_bd_pins sysref_capture/s_axi_resetn] \
  [get_bd_pins smartconnect_hpm0/aresetn] \
  [get_bd_pins axi_intc/s_axi_aresetn] \
  [get_bd_pins rfdc/s_axi_aresetn] \
  [get_bd_pins proc_sys_reset_192M/ext_reset_in]
  connect_bd_net -net rfdc_irq  [get_bd_pins rfdc/irq] \
  [get_bd_pins irq_concat/In1]
  connect_bd_net -net xlconcat_0_dout  [get_bd_pins irq_concat/dout] \
  [get_bd_pins axi_intc/intr]
  connect_bd_net -net zynq_ultra_ps_e_0_pl_clk0  [get_bd_pins zynq_ultra_ps_e_0/pl_clk0] \
  [get_bd_pins sysref_capture/s_axi_aclk] \
  [get_bd_pins proc_sys_reset/slowest_sync_clk] \
  [get_bd_pins smartconnect_hpm0/aclk] \
  [get_bd_pins axi_intc/s_axi_aclk] \
  [get_bd_pins zynq_ultra_ps_e_0/maxihpm0_fpd_aclk] \
  [get_bd_pins rfdc/s_axi_aclk]
  connect_bd_net -net zynq_ultra_ps_e_0_pl_resetn0  [get_bd_pins zynq_ultra_ps_e_0/pl_resetn0] \
  [get_bd_pins proc_sys_reset/ext_reset_in]

  # Create address segments
  assign_bd_address -offset 0xA0010000 -range 0x00010000 -with_name SEG_MTSclkwiz_Reg -target_address_space [get_bd_addr_spaces zynq_ultra_ps_e_0/Data] [get_bd_addr_segs sysref_capture/clkwiz/s_axi_lite/Reg] -force
  assign_bd_address -offset 0xA0000000 -range 0x00010000 -target_address_space [get_bd_addr_spaces zynq_ultra_ps_e_0/Data] [get_bd_addr_segs axi_intc/S_AXI/Reg] -force
  assign_bd_address -offset 0xB0000000 -range 0x00004000 -target_address_space [get_bd_addr_spaces zynq_ultra_ps_e_0/Data] [get_bd_addr_segs signal_capture/adc_00/bram_ctrl/S_AXI/Mem0] -force
  assign_bd_address -offset 0xB0004000 -range 0x00004000 -with_name SEG_bram_ctrl_Mem0_1 -target_address_space [get_bd_addr_spaces zynq_ultra_ps_e_0/Data] [get_bd_addr_segs signal_capture/adc_02/bram_ctrl/S_AXI/Mem0] -force
  assign_bd_address -offset 0xB0008000 -range 0x00004000 -with_name SEG_bram_ctrl_Mem0_2 -target_address_space [get_bd_addr_spaces zynq_ultra_ps_e_0/Data] [get_bd_addr_segs signal_capture/adc_10/bram_ctrl/S_AXI/Mem0] -force
  assign_bd_address -offset 0xB000C000 -range 0x00004000 -with_name SEG_bram_ctrl_Mem0_3 -target_address_space [get_bd_addr_spaces zynq_ultra_ps_e_0/Data] [get_bd_addr_segs signal_capture/adc_12/bram_ctrl/S_AXI/Mem0] -force
  assign_bd_address -offset 0xB0010000 -range 0x00004000 -with_name SEG_bram_ctrl_Mem0_4 -target_address_space [get_bd_addr_spaces zynq_ultra_ps_e_0/Data] [get_bd_addr_segs signal_capture/adc_20/bram_ctrl/S_AXI/Mem0] -force
  assign_bd_address -offset 0xB0014000 -range 0x00004000 -with_name SEG_bram_ctrl_Mem0_5 -target_address_space [get_bd_addr_spaces zynq_ultra_ps_e_0/Data] [get_bd_addr_segs signal_player/bram_ctrl/S_AXI/Mem0] -force
  assign_bd_address -offset 0xB0018000 -range 0x00004000 -with_name SEG_bram_ctrl_Mem0_6 -target_address_space [get_bd_addr_spaces zynq_ultra_ps_e_0/Data] [get_bd_addr_segs signal_capture/adc_22/bram_ctrl/S_AXI/Mem0] -force
  assign_bd_address -offset 0xB001C000 -range 0x00004000 -with_name SEG_bram_ctrl_Mem0_7 -target_address_space [get_bd_addr_spaces zynq_ultra_ps_e_0/Data] [get_bd_addr_segs signal_capture/adc_30/bram_ctrl/S_AXI/Mem0] -force
  assign_bd_address -offset 0xB0040000 -range 0x00004000 -with_name SEG_bram_ctrl_Mem0_8 -target_address_space [get_bd_addr_spaces zynq_ultra_ps_e_0/Data] [get_bd_addr_segs signal_capture/adc_32/bram_ctrl/S_AXI/Mem0] -force
  assign_bd_address -offset 0xB0030000 -range 0x00010000 -target_address_space [get_bd_addr_spaces zynq_ultra_ps_e_0/Data] [get_bd_addr_segs signal_player/gpio_enable/S_AXI/Reg] -force
  assign_bd_address -offset 0xB0020000 -range 0x00010000 -with_name SEG_gpio_trigger_Reg -target_address_space [get_bd_addr_spaces zynq_ultra_ps_e_0/Data] [get_bd_addr_segs signal_capture/signal_capture_trigger/S_AXI/Reg] -force
  assign_bd_address -offset 0xA0040000 -range 0x00040000 -target_address_space [get_bd_addr_spaces zynq_ultra_ps_e_0/Data] [get_bd_addr_segs rfdc/s_axi/Reg] -force


  # Restore current instance
  current_bd_instance $oldCurInst

  validate_bd_design
  save_bd_design
}
# End of create_root_design()


##################################################################
# MAIN FLOW
##################################################################

create_root_design ""


