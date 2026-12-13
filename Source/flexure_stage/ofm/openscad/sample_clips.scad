/* The standard sample clips used for the OpenFlexure Microscope.*/

// SPDX-License-Identifier: CERN-OHL-S-2.0
// For copyright and authorship information, see the Git history at:
// https://gitlab.com/openflexure/openflexure-microscope

use <./libs/lib_sample_clips.scad>

sample_clips_stl();

module sample_clips_stl(){
    for(a=[0,180]){
        rotate([0,-90,a]){
            translate([3.5, -11, -5]){
                default_sample_clip();
            }
        }
    }
}

