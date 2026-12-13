/* Lens spacer for Ligitech C270 Webcam.

This is an optics module that is to be used together with a camera
platform, to make a cheap optics module that uses the lens from the
webcam.
*/

// SPDX-License-Identifier: CERN-OHL-S-2.0
// For copyright and authorship information, see the Git history at:
// https://gitlab.com/openflexure/openflexure-microscope



use <./libs/microscope_parameters.scad>
use <./libs/lib_optics.scad>
use <./libs/optics_configurations.scad>
use <./libs/utilities.scad>

lens_spacer_stl();

// render on the x-y plane rather than in place
module lens_spacer_stl(){
    params = default_params();
    optics_config = c270lens_config();
    translate_z(-lens_spacer_z(params, optics_config)){
        lens_spacer(params, optics_config);
    }
}
