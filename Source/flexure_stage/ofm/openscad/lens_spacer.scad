/* Lens spacer for PiCamera V2.

This is an optics module that is to be used together with a camera
platform, to make a cheap optics module that uses the lens from the
PiCamera.
*/

// SPDX-License-Identifier: CERN-OHL-S-2.0
// For copyright and authorship information, see the Git history at:
// https://gitlab.com/openflexure/openflexure-microscope


use <./libs/microscope_parameters.scad>
use <./libs/lib_optics.scad>
use <./libs/optics_configurations.scad>

lens_spacer_stl();

module lens_spacer_stl(){
    params = default_params();
    optics_config = pilens_config();
    lens_spacer(params, optics_config);
}
