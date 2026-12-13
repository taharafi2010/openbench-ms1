// Open Bench MS1: slide clip shapes
// Copyright 2026 Open Bench. SPDX-License-Identifier: CERN-OHL-S-2.0
// Used by ms1_slide_mount.scad.
MODE = "assembly";
$fn = 64;
Z0 = 77;
PT = 3;
PD = 66;
AP = 40;
CS_L = 52.5; CS_W = 24.6; CS_D = 0.4;
HR = 24.5;
H = HR/sqrt(2);
FENCE = 13.2;
SP_R = 4.5;  WIN_R = 4.7;
SP_FLAT = 3.5; WIN_FLAT = 3.7;
PAD_R = 6.0;  PAD_TOP = 2.5;
CLEAR = 4.5;
CB_D = 8.6; CB_Z = 1.5;
LEAF_W = 1.65; LEAF_GAP = 0.8; N_LEAF = 3;
ARM_Z0 = 1.3; ARM_T = 1.2;
ARM_Y0 = -4.8;
ARM_Y1 = ARM_Y0 - N_LEAF*LEAF_W - (N_LEAF - 1)*LEAF_GAP;
ARM_YC = (ARM_Y0 + ARM_Y1)/2;
ROOT_X0 = -9.5; ROOT_X1 = -5.5;
NOSE_X = 13.68;
NOSE_Z = 0.25;
SKID = 2.9;
TIP_X0 = NOSE_X - SKID - 0.3; TIP_X1 = NOSE_X + SKID + 0.3;
TAB_X1 = TIP_X1 + 1.6;
FENCE_L = FENCE - H;
module d_shape(r, flat){ intersection(){ circle(r); translate([-r, -r]) square([2*r, r + flat]); } }
module clip(){
    difference(){
        union(){
            translate([0, 0, -PT]) linear_extrude(PT) d_shape(SP_R, SP_FLAT);
            intersection(){ cylinder(r = PAD_R, h = PAD_TOP); translate([-10, FENCE_L, 0]) cube([20, 20, 10]); }
            translate([ROOT_X0, FENCE_L, 0]) cube([-ROOT_X0, 3.4, PAD_TOP]);
            translate([ROOT_X0, ARM_Y1, ARM_Z0]) cube([ROOT_X1 - ROOT_X0, FENCE_L + 0.01 - ARM_Y1, PAD_TOP - ARM_Z0]);
            for (i = [0:N_LEAF - 1])
                translate([ROOT_X1 - 0.01, ARM_Y0 - LEAF_W - i*(LEAF_W + LEAF_GAP), ARM_Z0])
                    cube([TIP_X0 - ROOT_X1 + 0.02, LEAF_W, ARM_T]);
            hull(){
                translate([TIP_X0, ARM_Y1, ARM_Z0]) cube([0.1, ARM_Y0 - ARM_Y1, ARM_T]);
                for (y = [ARM_Y1 + 1.2, ARM_Y0 - 1.2]) translate([TAB_X1 - 1.2, y, ARM_Z0]) cylinder(r = 1.2, h = ARM_T, $fn = 24);
            }
            hull(){
                for (dx = [-0.5, 0.5]) translate([NOSE_X + dx, ARM_YC, NOSE_Z + 1.0]) sphere(1.0, $fn = 32);
                for (dx = [-SKID, SKID]) translate([NOSE_X + dx, ARM_YC, ARM_Z0 + 0.3]) rotate([90, 0, 0]) cylinder(r = 0.3, h = 2, center = true, $fn = 16);
            }
        }
        translate([0, 0, -10]) cylinder(d = CLEAR, h = 20, $fn = 32);
        translate([0, 0, CB_Z]) cylinder(d = CB_D, h = 10, $fn = 48);
        translate([-20, -20, PAD_TOP]) cube([60, 40, 10]);
    }
}
module clip_at(sx, sy){ translate([sx*H, sy*H, Z0 + PT]) mirror([sx < 0 ? 1 : 0, 0, 0]) mirror([0, sy < 0 ? 1 : 0, 0]) clip(); }
module clips(){ for (sx = [-1, 1], sy = [-1, 1]) clip_at(sx, sy); }
module platen(){
    translate([0, 0, Z0]) difference(){
        cylinder(d = PD, h = PT);
        translate([0, 0, -1]) cylinder(d = AP, h = PT + 2);
        for (sx = [-1, 1], sy = [-1, 1])
            translate([sx*H, sy*H, -1]) mirror([sx < 0 ? 1 : 0, 0, 0]) mirror([0, sy < 0 ? 1 : 0, 0])
                linear_extrude(PT + 2) d_shape(WIN_R, WIN_FLAT);
        translate([-CS_L/2, -CS_W/2, PT - CS_D]) cube([CS_L, CS_W, 1]);
        translate([0, 0, PT - 0.6]) difference(){ cylinder(d = PD + 2, h = 1); cylinder(d1 = PD, d2 = PD - 1.2, h = 0.6 + 0.001); }
        for (s = [-1, 1]) translate([-0.4, s*(PD/2 - 3) - 3, PT - 0.4]) cube([0.8, 6, 1]);
    }
}
module slide(){ color([0.75, 0.9, 1, 0.5]) translate([-38, -13, Z0 + PT]) cube([76, 26, 1]); }
if (MODE == "assembly"){ color([0.72, 0.75, 0.78]) platen(); color([0.25, 0.45, 0.85]) clips(); slide(); }
module screw_heads(){ for (sx = [-1, 1], sy = [-1, 1]) translate([sx*H, sy*H, Z0 + PT + CB_Z]) cylinder(d = 8.1, h = 4, $fn = 6); }
if (MODE == "moving_top"){ platen(); clips(); screw_heads(); translate([-38, -13, Z0 + PT]) cube([76, 26, 1.2]); }
if (MODE == "slide") slide();
if (MODE == "platen_print") translate([0, 0, -Z0]) platen();
if (MODE == "clips_print")
    for (i = [0:3]) translate([(i % 2)*30, floor(i/2)*21, PAD_TOP]) mirror([0, 0, 1])
        mirror([i >= 2 ? 1 : 0, 0, 0]) clip();
