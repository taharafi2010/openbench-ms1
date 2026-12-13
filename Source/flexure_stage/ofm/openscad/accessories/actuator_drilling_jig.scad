/* A jig for drilling the actuators.

An M3 screw should freely pass into the actuators before the nut is inserted. In
the past when 3D printers had poor hole-size tolerances, over-extruding was common
and the hole sometimes needed to be drilled-out. This jig is to support the column
during drilling.

**Please Note:** This jig has not been tested in years. This jig should not be needed
on a modern well-tuned printer. If you do need this jig we recommend tuning your
printer instead and re-printing the microscope.

However, if you do decide to drill out the hole for the M3 screw there is a risk that
the drill will snap the flexure at the bottom of the actuator column. You can use
this jig to stop the column rotating and damaging the flexure.

To use it, slide it in from the bottom. Then, when you drill out the hole, hold the
jig and *not* the body of the microscope, so no torque goes through the microscope
body.

An M4 screw can be used to mount the jig to a workbench.  
*/

// SPDX-License-Identifier: CERN-OHL-S-2.0
// For copyright and authorship information, see the Git history at:
// https://gitlab.com/openflexure/openflexure-microscope


use <../libs/microscope_parameters.scad>
use <../libs/utilities.scad>
use <../libs/libdict.scad>
use <../libs/compact_nut_seat.scad>

actuator_drilling_jig();

module actuator_drilling_jig(){
    params = default_params();
    actuator_h = key_lookup("actuator_h", params);
    outer_clearance = 0.5;
    clearance_radius = column_base_radius() + outer_clearance;

    difference(){
        translate_z(-7){
            offset_thick_section(h=actuator_h+5, offset=-outer_clearance, center=false, shift=false){
                nut_seat_void();
            }
        }

        //void for the actuator column
        minkowski(){
            actuator_column(actuator_h+1, no_voids=true, flip_nut_slot=true);
            cylinder(r=0.5, h=tiny(), $fn=8);
        }
        //clearance for the lever
        translate_x(-clearance_radius){
            mirror([0,1,0]){
                cube([clearance_radius*2,999,999]);
            }
        }
        //clearance for the column core
        cylinder(r=clearance_radius, $fn=16, h=999);
        //mounting bolt
        translate_z(-4){
            cylinder(r=4,h=6);
        }
        cylinder(r=2.6,h=999,center=true);
    }
}