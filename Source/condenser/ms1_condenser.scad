// Open Bench MS1: condenser
// Copyright 2026 Open Bench. SPDX-License-Identifier: CERN-OHL-S-2.0
// Needs OpenSCAD's roof feature switched on. Set MODE to a *_print name listed at the end of the file.
MODE = "assembly";
POS = 0;
$fn = 96;
Z_AP = 110; WT = 2; Z_FL = 112.5; FL_T = 1.2; R_FL = 16.5; BORE = 37.6;
R_AP = [13.71, 9.32, 5.74, 2.98]; DF_RI = 11.75; DF_RO = 13.71; CH = 1.2;
LABEL = ["O", "20", "10", "C", "DF"];
PIV = [0, 29]; RW = 47;
function hole_ang(k) = -90 + 72*k;
TR = 23; Z_TT = 141; LIP = 3; LIP_R = 21.9; GRID = 30.4; HEAD_RM = 4.4; CAP_T = 2.0; Z_CT = Z_TT + 1.6 + HEAD_RM + CAP_T;
Z_LUG = 121; LUG_R = 16;
BAND_IN = 44.5; Z_BAND = 107; LABEL_ANG = 36;
MAG_D = 6.15; MAG_T = 2.0; MAG_R = 41; MAG_GAP = 2.0; MAG_FIX = [90];
NW = 28; NCH = 1.6;
Z_POD = 97; FOOT_Y0 = 43.2; Y_BACK = 90.5; FOOT_T = 7.5;
FOOT_HOLES = [[-10, 48], [10, 48], [-10, 84.5], [10, 84.5]];
WIRE = [0, 84]; WIRE_D = 6.5;
HS = [[-7.5, 38], [7.5, 38]];
Y_RISER = 77;
GW = 6.5; GD = 3.4; ST = 1.2; RIB_W = GW + 5; RIB_Y1 = 29.5;
module m4_pilot(depth, d = 3.4) let(lt = (4.6 - d)/2/tan(30)) union(){ translate([0, 0, -depth]) cylinder(d = d, h = depth + 0.5, $fn = 24);
    translate([0, 0, -0.6]) cylinder(d = 4.6, h = 1.1, $fn = 32); translate([0, 0, -0.6 - lt]) cylinder(d1 = d, d2 = 4.6, h = lt + 0.001, $fn = 32); }
function bez(p0, p1, p2, p3, n = 24) = [for (i = [0:n]) let(t = i/n) pow(1-t,3)*p0 + 3*pow(1-t,2)*t*p1 + 3*(1-t)*t*t*p2 + pow(t,3)*p3];
TOP = bez([30, 128.2], [58, 128.2], [74, 141], [90.5, 128]);
UNDER = bez([45, Z_LUG], [53, Z_LUG], [55, Z_FL], [64, Z_FL]);
module neck_prof_raw() polygon(concat(
    [[30, Z_LUG]], [[45, Z_LUG]], UNDER, [[Y_RISER, Z_FL], [Y_RISER, Z_POD + FOOT_T], [FOOT_Y0 + 3, Z_POD + FOOT_T], [FOOT_Y0, Z_POD + FOOT_T - 3], [FOOT_Y0, Z_POD],
    [Y_BACK, Z_POD]], [for (i = [len(TOP) - 1:-1:0]) TOP[i]]));
module neck_prof() offset(r = 2.5, $fn = 32) offset(delta = -2.5) offset(r = -5, $fn = 32) offset(delta = 5) neck_prof_raw();
module ext_x(x0, x1) translate([x0, 0, 0]) rotate([90, 0, 90]) linear_extrude(x1 - x0) children();
module neck_body() union(){
    ext_x(-NW/2 + NCH - 0.01, NW/2 - NCH + 0.01) neck_prof();
    for (m = [0, 1]) mirror([m, 0, 0]) translate([NW/2 - NCH, 0, 0]) rotate([90, 0, 90])
        intersection(){ roof() neck_prof(); translate([-500, -500, 0]) cube([1000, 1000, NCH]); }
}
TG_W = 8.0; TG_D = 4.4;
module band(d0, d1) intersection(){ difference(){ if (d0 <= 0) offset(delta = 5) neck_prof(); else offset(delta = -d0) neck_prof(); offset(delta = -d1) neck_prof(); } translate([29, 118]) square([WIRE[1] - 29 + 0.01, 40]); }
module top_groove() union(){
    ext_x(-TG_W/2, TG_W/2) band(0, ST);
    for (k = [0:3]) ext_x(-TG_W/2 + 0.8*(k + 1), TG_W/2) band(ST + 0.8*k - 0.01, ST + 0.8*(k + 1));
}
module teardrop_z(d, h) hull(){ cylinder(d = d, h = h, $fn = 32); translate([-d/2*1.42, 0, 0]) cylinder(d = 0.1, h = h); }
module neck(){
    difference(){
        neck_body();
        top_groove();
        translate([PIV[0], PIV[1], Z_BAND - 0.5]) cylinder(r = RW + 1, h = Z_FL - (Z_BAND - 0.5) - 0.01, $fn = 240);
        for (p = FOOT_HOLES) translate([p[0], p[1], Z_POD]) mirror([0, 0, 1]) m4_pilot(7);
        translate([WIRE[0], WIRE[1], Z_POD - 1]) teardrop_z(WIRE_D, 60);
        for (p = HS) translate([p[0], p[1], Z_LUG]) mirror([0, 0, 1]) m4_pilot(6);
        for (a = MAG_FIX) translate(PIV + MAG_R*[cos(a), sin(a)]) translate([0, 0, Z_FL - 0.01]) teardrop_z(MAG_D, MAG_GAP + MAG_T + 0.01);
    }
}
module lug_plan() hull(){ circle(r = TR, $fn = 180); translate(PIV) circle(r = LUG_R, $fn = 96); }
module chamfered(z0, z1, cb, ct) hull(){ translate([0, 0, z0]) linear_extrude(0.01) offset(delta = -cb) children(); translate([0, 0, z0 + cb]) linear_extrude(z1 - z0 - cb - ct) children(); translate([0, 0, z1 - 0.01]) linear_extrude(0.01) offset(delta = -ct) children(); }
module rib_plan() translate([-RIB_W/2, BORE/2 - 1]) square([RIB_W, RIB_Y1 - BORE/2 + 1]);
module housing(){
    difference(){
        union(){
            chamfered(Z_FL, Z_LUG, 0.6, 1.5) lug_plan();
            cylinder(r = TR, h = Z_TT - LIP, $fn = 180);
            cylinder(r = LIP_R, h = Z_TT, $fn = 180);
            intersection(){ translate([0, 0, Z_LUG - 0.01]) cylinder(r1 = TR + 3, r2 = TR, h = 3, $fn = 180); translate([0, 0, Z_LUG - 1]) linear_extrude(5) offset(delta = -1.5) lug_plan(); }
            translate([0, 0, Z_LUG - 0.01]) linear_extrude(Z_TT - LIP - Z_LUG + 0.01) offset(r = 1.2, $fn = 24) offset(delta = -1.2) rib_plan();
            let(p = PIV + (RW + 0.6)*[cos(-90 + LABEL_ANG), sin(-90 + LABEL_ANG)], a = atan2(p[1], p[0]))
                rotate(a) translate([0, 0, Z_FL]) linear_extrude(2) polygon([[TR - 1, -2], [norm(p) - 0.4, 0], [TR - 1, 2]]);
        }
        translate([0, 0, -1]) cylinder(r = 300, h = Z_FL + 1);
        translate([0, 0, Z_FL + FL_T]) cylinder(d = BORE, h = 60, $fn = 180);
        translate([0, 0, Z_FL - 1]) cylinder(r = R_FL, h = FL_T + 2, $fn = 120);
        translate([PIV[0], PIV[1], Z_FL]) mirror([0, 0, 1]) m4_pilot(6.5);
        for (p = HS) translate([p[0], p[1], Z_FL - 1]) { cylinder(d = 6.5, h = 20, $fn = 32); cylinder(d = 10.8, h = 1 + 5.2, $fn = 48); }
        translate([-GW/2, RIB_Y1 - GD, Z_LUG + 3.6]) cube([GW, GD + 1, 30]);
    }
}
module ap_hole(r){ translate([0, 0, -0.01]) cylinder(r1 = r, r2 = r + CH, h = WT + 0.02); }
KN_N = 84; KN_W = 1.0; KN_D = 0.6; LBL_HALF = 9;
function lbl_ang(k) = hole_ang(k) + LABEL_ANG;
function near_label(a) = min([for (k = [0:4]) abs(((a - lbl_ang(k)) % 360 + 540) % 360 - 180)]) < LBL_HALF;
module wheel(){
    difference(){
        union(){
            cylinder(r = RW, h = WT, $fn = 240);
            translate([0, 0, Z_BAND - Z_AP]) difference(){ cylinder(r = RW, h = WT + Z_AP - Z_BAND, $fn = 240); translate([0, 0, -1]) cylinder(r = BAND_IN, h = 20, $fn = 240); }
        }
        translate([0, 0, -10]) cylinder(d = 4.3, h = 20, $fn = 32);
        for (k = [0:3]) rotate(hole_ang(k)) translate([PIV[1], 0, 0]) ap_hole(R_AP[k]);
        rotate(hole_ang(4)) translate([PIV[1], 0, 0]) difference(){
            ap_hole(DF_RO);
            translate([0, 0, -1]) cylinder(r1 = DF_RI, r2 = DF_RI - CH*(WT + 2)/WT, h = WT + 2);
            for (s = [0:2]) rotate(30 + 120*s) translate([0, -0.5, -1]) cube([DF_RO + CH + 1, 1.0, WT + 2]);
        }
        for (k = [0:4]) rotate(hole_ang(k) + 36) translate([MAG_R, 0, 0]) cylinder(d = MAG_D, h = WT + 1, $fn = 48);
        for (i = [0:KN_N - 1]) let(a = i*360/KN_N) if (!near_label(a)) rotate(a) translate([RW - KN_D, -KN_W/2, Z_BAND - Z_AP - 1]) cube([KN_D + 1, KN_W, 10]);
        translate([0, 0, Z_BAND - Z_AP - 0.01]) difference(){ cylinder(r = RW + 1, h = 0.41); cylinder(r1 = RW - 0.4, r2 = RW, h = 0.42, $fn = 240); }
        translate([0, 0, WT - 0.4]) difference(){ cylinder(r = RW + 1, h = 0.41); cylinder(r1 = RW, r2 = RW - 0.4, h = 0.42, $fn = 240); }
        for (k = [0:4]) rotate(lbl_ang(k)) translate([RW - 0.5, 0, (Z_BAND - Z_AP + WT)/2]) rotate([90, 0, 90])
            linear_extrude(1) text(LABEL[k], size = 3.2, halign = "center", valign = "center", font = "Liberation Sans:style=Bold");
    }
}
module wheel_placed(pos) translate([PIV[0], PIV[1], Z_AP]) rotate(-72*pos) wheel();
module hat(){
    difference(){
        union(){
            translate([0, 0, Z_TT - LIP]) hull(){ cylinder(r = TR, h = Z_CT - (Z_TT - LIP) - 1.2, $fn = 180); cylinder(r = TR - 1.2, h = Z_CT - (Z_TT - LIP), $fn = 180); }
            hull(){ translate([0, 0, Z_TT - LIP]) linear_extrude(0.01) offset(r = 1.2, $fn = 24) offset(delta = -1.2) rib_plan();
                    translate([0, 0, Z_CT - 1.2 - (RIB_Y1 - TR)]) linear_extrude(0.01) offset(r = 1.2, $fn = 24) offset(delta = -1.2) rib_plan();
                    translate([0, 0, Z_CT - 1.21]) linear_extrude(0.01) intersection(){ rib_plan(); circle(r = TR, $fn = 180); } }
        }
        translate([0, 0, Z_TT - LIP - 1]) cylinder(r = LIP_R + 0.15, h = LIP + 1, $fn = 180);
        translate([0, 0, Z_TT - 0.01]) intersection(){ cylinder(r = LIP_R + 0.15, h = Z_CT - CAP_T - Z_TT + 0.01, $fn = 180); translate([-GRID/2 - 3, -GRID/2 - 3, 0]) cube([GRID + 6, GRID + 6, 20]); }
        translate([-GW/2, LIP_R - 0.5, Z_TT - LIP - 0.01]) cube([GW, RIB_Y1 - ST - (LIP_R - 0.5), Z_TT + 1.6 + 2.5 - (Z_TT - LIP)]);
    }
}
module rib_strip() translate([-GW/2 + 0.12, RIB_Y1 - ST, 128.4]) cube([GW - 0.24, ST, Z_TT - LIP - 128.4 - 0.1]);
module neck_strip() ext_x(-TG_W/2 + 0.12, TG_W/2 - 0.12) intersection(){ difference(){ neck_prof(); offset(delta = -ST) neck_prof(); } translate([30.4, 118]) square([WIRE[1] - 30.4 - 3.8, 40]); }
module retainer2(){ translate([0, 0, Z_FL + FL_T + 0.6]) difference(){ cylinder(d = BORE - 0.4, h = Z_TT - 1.6 - 0.3 - (Z_FL + FL_T + 0.6), $fn = 180); translate([0, 0, -1]) cylinder(d = 34, h = 40); } }
module led_grid(){ for (i = [-1:1], j = [-1:1]) translate([i*10, j*10, Z_TT]) { color([0.1, 0.1, 0.12]) rotate(22.5) cylinder(r = 5.4, h = 1.6, $fn = 8); color("white") translate([-2.5, -2.5, -1.6]) cube([5, 5, 1.6]); } }
B1 = [0.42, 0.43, 0.46]; B2 = [0.52, 0.53, 0.56];
if (MODE == "assembly"){
    color(B1) neck(); color(B2) housing(); color([0.2, 0.2, 0.22]) wheel_placed(POS); color(B1) { hat(); rib_strip(); neck_strip(); }
}
if (MODE == "neck") neck();
if (MODE == "housing") housing();
if (MODE == "wheel" || MODE == "wheel_at") wheel_placed(POS);
if (MODE == "hat") hat();
if (MODE == "rib_strip") rib_strip();
if (MODE == "neck_strip") neck_strip();
if (MODE == "retainer2") retainer2();
if (MODE == "neck_print") rotate([0, 90, 0]) translate([NW/2, 0, 0]) neck();
if (MODE == "housing_print") translate([0, 0, -Z_FL]) housing();
if (MODE == "wheel_print") translate([0, 0, WT]) mirror([0, 0, 1]) wheel();
if (MODE == "hat_print") translate([0, 0, Z_CT]) mirror([0, 0, 1]) hat();
if (MODE == "rib_strip_print") rotate([-90, 0, 0]) translate([0, -RIB_Y1, 0]) rib_strip();
if (MODE == "neck_strip_print") rotate([0, 90, 0]) translate([TG_W/2, 0, 0]) neck_strip();
if (MODE == "retainer2_print") translate([0, 0, -(Z_FL + FL_T + 0.6)]) retainer2();
