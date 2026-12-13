/* An experimental printable tension band.

This is the design file for a TPU-printed tension band. The lifetime of this band
has not been tested. We recommend buying the Viton band as specified in the assembly
instructions rather than printing this.

Print this part using .1mm layer height, with randomized perimeter start and
end positions if possible. For strength, The part should be printed entirely
with perimeters, no gap fill. The part is designed to be printed with a 0.4mm
nozzle.
*/

// SPDX-License-Identifier: CERN-OHL-S-2.0
// For copyright and authorship information, see the Git history at:
// https://gitlab.com/openflexure/openflexure-microscope


$fn = 64;

actuator_tension_band(nozzle_width=0.4);

module actuator_tension_band(nozzle_width){
    band_height = 1.8;
    ideal_band_thickness = 1.5;
    band_inner_diameter = 30;

    actual_band_thickness = ideal_band_thickness - (ideal_band_thickness % nozzle_width);
    band_outer_diameter = band_inner_diameter + actual_band_thickness * 2;

    difference(){
        cylinder(h=band_height, d=band_outer_diameter, center = true);
        cylinder(h=band_height+1, d=band_inner_diameter, center = true);
    }
}
