// Open Bench MS1: flexure body, gears, Z foot and objective holder
// Derived from the OpenFlexure Microscope, https://gitlab.com/openflexure/openflexure-microscope (modified December 2026)
// Copyright the OpenFlexure project contributors and 2026 Open Bench. SPDX-License-Identifier: CERN-OHL-S-2.0
// Set MODE to: body_print | gears | z_foot_print | holder_print
use <ofm/openscad/libs/utilities.scad>
use <ofm/openscad/libs/libdict.scad>
use <ofm/openscad/libs/microscope_parameters.scad>
use <ofm/openscad/libs/main_body_structure.scad>
use <ofm/openscad/libs/main_body_transforms.scad>
use <ofm/openscad/libs/z_axis.scad>
use <ofm/openscad/libs/wall.scad>
use <ofm/openscad/libs/compact_nut_seat.scad>
use <ofm/openscad/libs/libfeet.scad>
use <ofm/openscad/libs/rms_thread.scad>
use <ofm/openscad/libs/gears.scad>
use <ofm/rendering/librender/electronics.scad>
use <ofm/rendering/librender/render_utils.scad>
use <ofm/rendering/librender/assembly_parameters.scad>
MODE = "body";
F = 28;
SAMPLE_Z = 49;
STAGE_T = 8;
PARFOCAL = 40.6;
SHOULDER = 7 + (45 - PARFOCAL);
THREAD_L = 4.5;
RMS_D_OFFSET = 0.9;
OBJ_D = 25.5; OBJ_L = 18.0; OBJ_FRONT_D = 23.3; OBJ_FRONT_L = 16.0; OBJ_NOSE_L = 6.0; OBJ_TIP_D = 15.0;
COLLAR_W = 31.0;
RING_OD = 26.0;
RING_BOT = 0.2;
COLLAR_TOP = 11.0;
ARM_Z0 = 7.6;
WEDGE_Z0 = 19.0;
WEDGE_Z1 = 32.0;
p = replace_multiple_values(
    [["sample_z", SAMPLE_Z], ["stage_t", STAGE_T], ["foot_height", F]], default_params());
Z_TRIM = 38.7;
module ms1_z_trim(){ translate([-40, -40, Z_TRIM]) cube([80, 72, 30]); }
module ms1_z_moving(p){
    difference(){
        union(){ z_axis_flexures(p); z_axis_struts(p); objective_mount(p); }
        ms1_z_trim();
    }
}
module ms1_z_actuator(p){
    ms1_z_moving(p);
    z_actuator_column(p);
    difference(){
        translate_y(z_nut_y(p)) screw_seat(p, key_lookup("actuator_h", p), tilt=z_actuator_tilt(p),
            travel=z_actuator_travel(p), extra_z_space=z_actuator_extra_space(p),
            include_motor_lugs=true, lug_angle=180, lug_brackets=true);
        z_axis_clearance(p);
        objective_mounting_screw_access(p);
    }
}
module ms1_walls_z(p){
    difference(){
        union(){
            add_hull_base(microscope_base_t()){
                reflect_x() wall_inside_xy_actuators(p);
                reflect_x() wall_outside_xy_actuators(p);
                reflect_x() wall_between_actuators(p);
                z_axis_casing(p, condenser_mount=false, cable_housing=false);
            }
            mounting_hole_lugs(p);
        }
        z_axis_casing_cutouts(p);
        xy_actuator_cut_outs(p);
        central_optics_cut_out(p);
    }
}
module ms1_body(){
    difference(){ xy_positioning_system(p); z_axis_casing_cutouts(p); }
    ms1_z_actuator(p);
    ms1_walls_z(p);
}
SUP_GAP = 0.2; SUP_T = 1.0;
module ms1_support_pair(a, b, l, tops, z0 = 0){
    NK = 0.4;
    for (k = [0, 1]){
        translate([[a, b][k] - SUP_T/2, -l/2, z0 + (z0 > 0 ? NK : 0)]) cube([SUP_T, l, tops[k] - SUP_GAP - z0 - (z0 > 0 ? NK : 0)]);
        if (z0 > 0) translate([[a, b][k] - NK/2, -l/2, z0]) cube([NK, l, NK + 0.01]);
    }
    for (z = [z0 + 4 : 6 : min(tops) - 4]) translate([a, -l/2, z]) cube([b - a, l, 0.8]);
    if (z0 == 0) translate([a, -l/2, 0]) cube([b - a, l, 0.6]);
}
module ms1_bridge_supports(){
    for (s = [-1, 1]) mirror([s < 0 ? 1 : 0, 0, 0]) ms1_support_pair(20.0, 23.8, 7, [42, 41.5]);
    rotate(-90) ms1_support_pair(20.4, 22.2, 12, [42, 41.5], z0 = 1);
}
if (MODE == "body") translate_z(F) ms1_body();
if (MODE == "body_print"){ exterior_brim(r=key_lookup("smart_brim_r", p)) ms1_body(); ms1_bridge_supports(); }
if (MODE == "bridge_supports") ms1_bridge_supports();
module ms1_xy_foot(letter){
    travel = xy_actuator_travel(p) + actuator_travel_clearance_foot() + xy_travel_adjustment(p);
    foot(p, travel=travel, bottom_tilt=0, actuator_tilt=0, lie_flat=false, letter=letter);
}
module ms1_xy_feet_in_place(){
    for (i = [0, 1]) leg_frame(p, [-45, 45][i]) translate_y(actuating_nut_r(p)) ms1_xy_foot(["X", "Y"][i]);
}
module ms1_z_foot_in_place(){
    translate_y(z_nut_y(p)) middle_foot(p, lie_flat=false, letter="Z");
}
if (MODE == "xy_feet") translate_z(F) ms1_xy_feet_in_place();
if (MODE == "z_foot") translate_z(F) ms1_z_foot_in_place();
if (MODE == "z_foot_print") middle_foot(p, lie_flat=true, letter="Z");
ZF_CL = 0.3; ZF_CH = 0.5;
module zf_frame() { h = F - 2; t = z_actuator_tilt(p);
    translate_y(z_nut_y(p) + h*tan(t)) translate_z(-h) children(); }
module zf_keep() { h = F - 2; t = z_actuator_tilt(p);
    zf_frame() {
        angled_extrude(t, 0, offset = -ZF_CL, h = 2*(h + 1.5 - ZF_CH)) nut_seat_void();
        hull() { angled_extrude(t, 0, offset = -ZF_CL, z = h + 1.5 - ZF_CH) nut_seat_void();
                 angled_extrude(t, 0, offset = -ZF_CL - ZF_CH, z = h + 1.6) nut_seat_void(); }
    } }
module ms1_z_foot_loose_in_place() difference() {
    ms1_z_foot_in_place();
    difference() { translate([-60, -60, 0.001]) cube([120, 200, 20]); zf_keep(); }
}
module ms1_z_foot_loose_print() { h = F - 2; t = z_actuator_tilt(p); tilt = -t; l = actuator_housing_xy_size().y;
    translate_y(l/2*tan(tilt)*sin(t)) rotate_x(tilt) translate_z(-l/2*tan(tilt)) translate_z(h) translate_y(-h*tan(t) - z_nut_y(p))
        ms1_z_foot_loose_in_place(); }
if (MODE == "z_foot_loose") translate_z(F) ms1_z_foot_loose_in_place();
if (MODE == "z_foot_loose_print") ms1_z_foot_loose_print();
module ms1_foot_holes(grow=0){
    for (a = [-45, 45]) leg_frame(p, a) translate([0, actuating_nut_r(p), -1.07])
        linear_extrude(5.13) offset(delta=grow) nut_seat_silhouette(offset=-actuator_wall_t());
    translate_z(-1.07) linear_extrude(5.13) offset(1 + grow) hull() projection() translate_z(F) ms1_z_foot_in_place();
}
if (MODE == "foot_holes") ms1_foot_holes();
module ms1_objective_screw_cutout(){
    z = objective_mount_screw_pos(p).z;
    nose = objective_mount_y() - 0.2;
    translate([0, nose + 1, z]) rotate_x(90) m4_selftap_hole(h=nose + 1 - (OBJ_D/2 + 0.25 + 0.8));
    translate([0, nose + 1, z]) rotate_x(90) cylinder(d=4.4, h=1.8, $fn=24);
    translate([0, nose - 0.8, z]) rotate_x(90) cylinder(d1=4.4, d2=3.4, h=0.5, $fn=24);
}
module ms1_objective_holder(){
    difference(){
        union(){
            translate_z(RING_BOT) cylinder(d=RING_OD, h=ARM_Z0 - RING_BOT + 0.01, $fn=96);
            translate_z(ARM_Z0) cylinder(d1=RING_OD, d2=COLLAR_W, h=(COLLAR_W - RING_OD)/2 + 0.01, $fn=96);
            translate_z(ARM_Z0 + (COLLAR_W - RING_OD)/2) cylinder(d=COLLAR_W, h=SHOULDER + 2 - ARM_Z0 - (COLLAR_W - RING_OD)/2, $fn=96);
            hull(){
                translate_z(ARM_Z0) cylinder(d=RING_OD, h=SHOULDER + 2 - ARM_Z0, $fn=96);
                translate_z(WEDGE_Z0) objective_fitting_wedge(h=WEDGE_Z1 - WEDGE_Z0);
            }
        }
        ms1_objective_screw_cutout();
        translate_z(SHOULDER - THREAD_L) rms_thread_cutter(h=THREAD_L + 0.4, d_offset=RMS_D_OFFSET);
        translate_z(SHOULDER) cylinder(d=OBJ_D + 0.5, h=OBJ_L + 0.5, $fn=96);
        translate_z(SHOULDER + OBJ_L + 0.49) cylinder(d=OBJ_FRONT_D + 0.6, h=99, $fn=96);
        translate_z(RING_BOT - 1) cylinder(d=20, h=SHOULDER - THREAD_L - RING_BOT + 1.01, $fn=96);
        translate_z(RING_BOT - 1) cylinder(d=19.2, h=SHOULDER + 1, $fn=96);
    }
}
module ms1_objective_standin() translate_z(F + SHOULDER) {
    translate_z(-5) cylinder(d=20.3, h=5.01, $fn=64);
    cylinder(d=OBJ_D, h=OBJ_L, $fn=96);
    translate_z(OBJ_L - 0.01) cylinder(d=OBJ_FRONT_D, h=OBJ_FRONT_L + 0.01, $fn=96);
    translate_z(OBJ_L + OBJ_FRONT_L - 0.01) cylinder(d1=OBJ_FRONT_D, d2=OBJ_TIP_D, h=OBJ_NOSE_L, $fn=96);
}
if (MODE == "objective") ms1_objective_standin();
if (MODE == "holder") translate_z(F) ms1_objective_holder();
if (MODE == "holder_print") translate_z(-RING_BOT) ms1_objective_holder();
if (MODE == "clamp_spacer") difference(){ cylinder(d = 8.0, h = 2.0, $fn = 64); translate_z(-1) cylinder(d = 4.5, h = 4, $fn = 32); }
if (MODE == "rms_test") for (i = [0:2]) translate([i*30, 0, 0]) difference(){
    cylinder(d = 26, h = THREAD_L + 1.2, $fn = 96);
    translate_z(-0.4) rms_thread_cutter(h = THREAD_L + 1.2, d_offset = [0.8, 1.0, 1.2][i]);
    translate_z(-1) cylinder(d = 19.2, h = 20, $fn = 96);
    for (k = [0:i]) rotate(90 + k*12) translate([12.4, 0, THREAD_L + 0.6]) cube([2, 1.2, 2], center = true);
}
module m4_hex_x25_simple(){ translate_z(-25) cylinder(d=4, h=25, $fn=16); cylinder(d=8.08, h=2.8, $fn=6); }
module ms1_drive(part){
    h = xy_actuator_inner_h(p);
    for (a = [-45, 45]) leg_frame(p, a) translate_y(actuating_nut_r(p)){
        translate_z(h + actuator_top_t() + 1){
            if (part == "large_gears") rotate_z(a > 0 ? 135 : 45) large_gear();
            if (part == "screws") translate(large_gear_screw_pos()) m4_hex_x25_simple();
        }
        translate([0, 20, y_motor_z_pos(p)]) rotate_z(180){
            if (part == "motors") motor28BYJ48_wo_wire();
            if (part == "small_gears") place_part(small_gear_pos()) small_gear();
        }
    }
    hz = z_actuator_inner_h(p);
    translate_y(z_nut_y(p)) rotate([z_actuator_tilt(p), 0, 0]){
        translate_z(hz + actuator_top_t() + 1){
            if (part == "z_gear") large_gear();
            if (part == "screws") translate(large_gear_screw_pos()) m4_hex_x25_simple();
        }
        translate([0, -20, z_motor_z_pos(p)]){
            if (part == "z_motor") motor28BYJ48_wo_wire();
            if (part == "z_gear") place_part(small_gear_pos()) small_gear();
        }
    }
}
if (MODE == "drive_motors") translate_z(F) ms1_drive("motors");
if (MODE == "drive_large_gears") translate_z(F) ms1_drive("large_gears");
if (MODE == "drive_small_gears") translate_z(F) ms1_drive("small_gears");
if (MODE == "drive_screws") translate_z(F) ms1_drive("screws");
if (MODE == "z_motor") translate_z(F) ms1_drive("z_motor");
if (MODE == "z_gear") translate_z(F) ms1_drive("z_gear");
module ms1_gears_print(){
    for (i = [0, 1, 2]) translate([i*34, 0, 0]) large_gear();
    for (i = [0, 1, 2]) translate([i*20, 30, 0]) small_gear();
}
if (MODE == "gears") ms1_gears_print();
if (MODE == "xy_feet_cut") difference(){ translate_z(F) ms1_xy_feet_in_place(); ms1_foot_holes(grow=0.25); }
if (MODE == "xy_feet_test_print") for (i = [0, 1]) translate([i*36, 0, 0])
    foot(p, travel=xy_actuator_travel(p) + actuator_travel_clearance_foot() + xy_travel_adjustment(p),
         bottom_tilt=0, actuator_tilt=0, lie_flat=true, letter=["X", "Y"][i]);
if (MODE == "lug_probe") { $ms1_probe = true; translate_z(F) ms1_body(); }
