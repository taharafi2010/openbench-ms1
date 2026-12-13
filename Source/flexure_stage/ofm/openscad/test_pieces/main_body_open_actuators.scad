/* Build a version of the main body with open holes to view the actuators.

Use with feet_open_slot.scad to view the band and actuator motion
all the way to the upper and lower stops
*/

// SPDX-License-Identifier: CERN-OHL-S-2.0
// For copyright and authorship information, see the Git history at:
// https://gitlab.com/openflexure/openflexure-microscope

use <../libs/utilities.scad>
use <../libs/libdict.scad>
use <../libs/microscope_parameters.scad>
use <../libs/main_body_structure.scad>


//Note that the main body is complex enough you should run Render not preview
// To use in preview wrap with render(6)
VERSION_STRING = "Open\nActuator";
HASH = "#untracked";
MANUAL = false;

main_body_open_actuators_stl(VERSION_STRING, HASH, MANUAL);

/* A version of the main body with open holes to view the actuators.

Build a complete microscope using feet_open_slot.stl to view the band and 
actuator motion all the way to the upper and lower stops

:param version_string: string to mark the version on the side of the microscope
:param hash: string to mark the commit hash on the inner wall of the microscope
:param manual: boolean for excluding motor lugs and cable channels
*/
module main_body_open_actuators_stl(version_string, hash, manual=false){
    motor_params = default_params();
    no_lug_params = replace_value("include_motor_lugs", false, motor_params);
    params = manual? no_lug_params : motor_params;
    smart_brim_r = key_lookup("smart_brim_r", params);
    exterior_brim(r=smart_brim_r){
        difference(){
            main_body(params, version_string, hash);
            open_actuator_cutouts(params);
        }
    }
}
