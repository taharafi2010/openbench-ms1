/* Clips for mini culture plates, 39mm outer diameter and 12.4mm high.*/

// SPDX-License-Identifier: CERN-OHL-S-2.0
// For copyright and authorship information, see the Git history at:
// https://gitlab.com/openflexure/openflexure-microscope

use <../libs/lib_sample_clips.scad>

$fn=32;

mini_culture_plate_clips_stl();

module mini_culture_plate_clips_stl(){
    clamp_point = [0, 19/2+3, 12.4-1.5];
    for(a=[0,180]){
        rotate([0,-90,a]){
            translate([3, 0, -5]){
                sample_clip(clamp_point,slope=7.5);
            }
        }
    }
}

