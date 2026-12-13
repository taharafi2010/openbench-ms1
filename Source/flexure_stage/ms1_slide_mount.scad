// Open Bench MS1: slide block and clips
// Copyright 2026 Open Bench. SPDX-License-Identifier: CERN-OHL-S-2.0
// Set MODE to: block_print | tall_clips_print
include <ms1_slide_clips.scad>
MODE = "assembly";
RISE = 4;
TT = PT + RISE;
AP_UP = 34;
LEG_CL = 0.25;
module corner(sx, sy) translate([sx*H, sy*H, 0]) mirror([sx < 0 ? 1 : 0, 0, 0]) mirror([0, sy < 0 ? 1 : 0, 0]) children();
module tall_clip() difference(){
    union(){
        difference(){ clip(); translate([-50, -50, -50]) cube([100, 100, 50]); }
        hull(){ linear_extrude(0.01) intersection(){ circle(PAD_R); translate([-10, FENCE_L]) square(20); }
                translate([0, 0, -2]) linear_extrude(0.01) circle(PAD_R); }
        translate([0, 0, -RISE]) cylinder(r = PAD_R, h = RISE - 1.99);
        translate([0, 0, -TT]) linear_extrude(PT + 0.01) d_shape(SP_R, SP_FLAT);
    }
    translate([0, 0, -TT - 1]) cylinder(d = CLEAR, h = TT + 10, $fn = 32);
    translate([0, 0, -RISE + CB_Z]) cylinder(d = CB_D, h = 30, $fn = 48);
}
module block() difference(){
    cylinder(d = PD, h = TT, $fn = 128);
    translate([0, 0, -0.01]) cylinder(d1 = AP, d2 = AP_UP, h = PT + 0.01, $fn = 128);
    cylinder(d = AP_UP, h = TT + 1, $fn = 128);
    for (sx = [-1, 1], sy = [-1, 1]) corner(sx, sy) {
        translate([0, 0, -1]) linear_extrude(TT) d_shape(WIN_R, WIN_FLAT);
        translate([0, 0, PT]) cylinder(r = PAD_R + LEG_CL, h = TT);
    }
    translate([-CS_L/2, -CS_W/2, TT - CS_D]) cube([CS_L, CS_W, 1]);
    translate([0, 0, TT - 0.6]) difference(){ cylinder(d = PD + 2, h = 1); cylinder(d1 = PD, d2 = PD - 1.2, h = 0.601); }
    for (s = [-1, 1]) translate([-0.4, s*(PD/2 - 3) - 3, TT - 0.4]) cube([0.8, 6, 1]);
}
module tall_clips() for (sx = [-1, 1], sy = [-1, 1]) translate([0, 0, Z0 + TT]) corner(sx, sy) tall_clip();
module tall_slide(t = 1) translate([-38, -13, Z0 + TT]) cube([76, 26, t]);
if (MODE == "block") translate([0, 0, Z0]) block();
if (MODE == "clips") tall_clips();
if (MODE == "slide_tall") tall_slide();
if (MODE == "moving_top_tall"){ translate([0, 0, Z0]) block(); tall_clips(); tall_slide(); }
if (MODE == "block_print") block();
if (MODE == "tall_clips_print") for (i = [0:3]) translate([(i % 2)*30, floor(i/2)*21, PAD_TOP]) mirror([0, 0, 1]) mirror([i >= 2 ? 1 : 0, 0, 0]) tall_clip();
