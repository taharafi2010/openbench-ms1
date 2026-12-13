/* A main body for the Manual Microscope.

This generates a version of the main body designed for manual operation.

This version of the body has no cable tidy channels, and no motor lugs.

By default the version string will read `Custom` and the internal hash `#untracked`.
This is as expected. Version strings and hashes are added when the microscope is
built in CI on GitLab.
*/

// SPDX-License-Identifier: CERN-OHL-S-2.0
// For copyright and authorship information, see the Git history at:
// https://gitlab.com/openflexure/openflexure-microscope

use <./libs/utilities.scad>
use <./libs/libdict.scad>
use <./libs/microscope_parameters.scad>
use <./libs/main_body_structure.scad>

//Note that the main body is complex enough you should run Render not preview
// To use in preview wrap with render(6)
VERSION_STRING = "Custom";
HASH = "#untracked";
main_body_manual_stl(VERSION_STRING, HASH);

module main_body_manual_stl(version_string, hash){
    params = default_params();
    no_lug_params = replace_value("include_motor_lugs", false, params);
    smart_brim_r = key_lookup("smart_brim_r", no_lug_params);
    exterior_brim(r=smart_brim_r){
        main_body(no_lug_params, version_string, hash);
    }
}