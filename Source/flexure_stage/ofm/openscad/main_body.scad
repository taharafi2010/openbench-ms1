/* The main body for the OpenFlexure Microscope.

This generates the standard main body for the OpenFlexure microscope.

By default the version string will read `Custom` and the internal hash `#untracked`. This
is as expected. Version strings and hashes are added when the microscope is built in CI
on GitLab.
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
main_body_stl(VERSION_STRING, HASH);

module main_body_stl(version_string, hash){
    params = default_params();
    smart_brim_r = key_lookup("smart_brim_r", params);
    exterior_brim(r=smart_brim_r){
        main_body(params, version_string, hash);
    }
}
