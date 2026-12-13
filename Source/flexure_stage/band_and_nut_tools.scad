// Open Bench MS1: band tool and nut tool
// Derived from the OpenFlexure Microscope. SPDX-License-Identifier: CERN-OHL-S-2.0
use <ofm/openscad/libs/utilities.scad>
use <ofm/openscad/libs/libdict.scad>
use <ofm/openscad/libs/microscope_parameters.scad>
use <ofm/openscad/libs/lib_actuator_assembly_tools.scad>
p = replace_multiple_values([["sample_z", 49], ["stage_t", 8], ["foot_height", 28]], default_params());
translate_x(12) band_tool_arms(p, vertical=false);
translate_z(holder_height()) rotate_x(180) band_tool_holder(p);
translate_y(40) nut_tool();
