/* Mounting functions and modules for an m12 lens camera. 

This file contains a partial set of the the functions and modules in the pattern
pre-defined by `libs/cameras.scad`.

This mounts the M12 camera in place of the standard M12 lens mount. As many M12 lens cameras
exist, it does not define the board size or a pattern for other other mounting holes.
*/

// SPDX-License-Identifier: CERN-OHL-S-2.0
// For copyright and authorship information, see the Git history at:
// https://gitlab.com/openflexure/openflexure-microscope


use <../utilities.scad>
use <../libdict.scad>


/* y-position of the lugs for mounting screws*/
function m12_lens_holder_mounting_screw_y() = 9;
/* Radius of the mounting lugs*/
function m12_lens_holder_mounting_screw_lug_r() = 2.2;


$fn=32;

function m12_camera_dict() = [["mount_height", 4],
                              ["sensor_height", 0.5]];//Height of the sensor above the PCB

module usbcam_lens_mount(){
    // the tube into which the lens screws
    lens_holder_tube_r = 13.5/2;
    // the height of the tube above the PCB
    lens_holder_tube_h = 12.6;
    lens_holder_box_h = 3.6;
    // box at the bottom of the tube
    lens_holder_box = [2,2,0] * lens_holder_tube_r + [0,0,1] * lens_holder_box_h;
    union(){
        cylinder(r=lens_holder_tube_r, h=lens_holder_tube_h, $fn=16);
        translate_z(lens_holder_box_h/2){
            cube(lens_holder_box, center=true);
        }
        hull(){
            reflect_y(){
                translate_y(m12_lens_holder_mounting_screw_y()){
                    cylinder(r=m12_lens_holder_mounting_screw_lug_r(), h=lens_holder_box_h, $fn=12);
                }
            }
        }
    }
}
usbcam_lens_mount();

module m12_camera_mount(){
    h = key_lookup("mount_height", m12_camera_dict());
    sy = m12_lens_holder_mounting_screw_y();
    sr = m12_lens_holder_mounting_screw_lug_r()+0.5;
    box_w = 13.2 + 1;
    sensor_w = 10 + 0.8;
    solder_w = (box_w-1.2*2);
    translate_z(-h){
        difference(){
            linear_extrude(h+tiny()){
                difference(){
                    union(){
                        square(box_w, center=true);
                        hull(){
                            reflect([0,1]){
                                translate([0,sy]){
                                    circle(r=sr, $fn=16);
                                }
                            }
                        }
                    }
                    //screws
                    reflect([0,1]){
                        translate([0,sy]){
                            circle(d=1.5, $fn=16);
                        }
                    }
                }
            }
            //chamfer the screw holes
            reflect_y(){
                translate_y(sy){
                    cylinder(r1=3, r2=0,h=4, center=true);
                    deformable_hole_trylinder(1.5/2,2.1/2,h=12, center=true);
                }
            }
            // enlarge the cut out for the sensor
            // NB the solder terminals will distort the thin bottom, this
            // is intentional, to help with bed adhesion
            cube([sensor_w, sensor_w, 2],center=true);
            sequential_hull(){
                translate_z(0.7){
                    cube([solder_w,solder_w,tiny()],center=true);
                }
                translate_z(0.7+(solder_w-sensor_w)/2){
                    cube([sensor_w, sensor_w, tiny()],center=true);
                }
                translate_z(2){
                    cube([sensor_w, sensor_w, tiny()],center=true);
                }
                translate_z(h+tiny()){
                    cylinder(r=5,h=tiny());
                }
            }
        }
    }
}

