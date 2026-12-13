// Open Bench MS1: six-bolt joint between the stage and the phone head
// Copyright 2026 Open Bench. SPDX-License-Identifier: CERN-OHL-S-2.0
// Set MODE to: chassis | shell | optics_insert | tower | bolts | inserts
MODE = "chassis";
$fn = 64;
TUB = -37.6; FACE = -52.0;
PADY = -52.05;
WALL = -53.6; DEEP = -64.2;
T = [[-23, 38.7], [23, 38.7]]; O = [[-41.2, 24.5], [29.2, 24.5]]; M = [[-21.45, 15], [21.45, 15]];
ALL = concat(T, O, M);
CB_D = 7.7; SEAT = -41.8; CLR = 4.5;
INS_D = 5.7; INS_L = 8.1; HOLE_Y = -62.9;
BOLT_L = 20;
module cy(p, d, y0, y1) translate([p[0], y1, p[1]]) rotate([90, 0, 0]) cylinder(d = d, h = y1 - y0);
module ext(y0, y1) translate([0, y1, 0]) rotate([90, 0, 0]) linear_extrude(y1 - y0) children();
module m4_lead_in(){ translate([0, 0, -0.6]) cylinder(d = 4.6, h = 1.2, $fn = 32); translate([0, 0, -1.64]) cylinder(d1 = 3.4, d2 = 4.6, h = 1.041, $fn = 32); }
module td2(r, x, z) translate([x, z]) union(){ circle(r); intersection(){ rotate(45) square(2*r, center = true); translate([-2*r, 0]) square([4*r, 2*r]); } }
module chassis() difference(){
    union(){ import("base/chassis.stl", convexity = 12);
        ext(FACE, TUB) offset(delta = 0.05) for (x = [-20, 20]) td2(4.55, x, 18); }
    ext(FACE - 1, TUB + 0.5) td2(10.55, 0, 18);
    for (p = [[56, -28], [-56, -28], [56, 76], [-56, 76]]) translate([p[0], p[1], 31]) m4_lead_in();
    for (p = ALL) { cy(p, CLR, FACE - 1, TUB + 1); cy(p, CB_D, SEAT, TUB + 0.01);
        translate([p[0], SEAT + 0.001, p[1]]) rotate([90, 0, 0]) cylinder(d1 = CLR + 0.8, d2 = CLR, h = 0.4); }
}
module window2() polygon([[-38.2, 0], [-38.2, 20.4], [-35.7, 22.9], [-24.3, 22.9], [-24.3, 22.2], [-13.5, 33], [13.5, 33], [24.3, 22.2], [26.7, 19.8], [26.7, 0]]);
module old_window2() union(){ translate([-38.2, 2.4]) square([63.95, 3.7]); polygon([[-38.2, 6], [25.75, 6], [32, 12.25], [32, 22], [14, 40], [-26, 40], [-44, 22], [-44, 11.8]]); }
module lintel(x0, x1) rotate([90, 0, 90]) translate([0, 0, x0]) linear_extrude(x1 - x0)
    polygon([[WALL + 0.3, 46], [WALL + 0.3, 23.4], [WALL, 23.7], [DEEP, 34.3], [DEEP, 46 - 1], [DEEP + 1, 46]]);
module bosses() difference(){
    union(){ lintel(-46.4, -18); lintel(18, 34.4);
        translate([0, 0, 0]) ext(DEEP, WALL + 0.3) polygon([[-46.4, 2.4], [-38.4, 2.4], [-38.4, 20.2], [-35.7, 22.9], [-35.7, 46], [-46.4, 46]]);
        ext(DEEP, WALL + 0.3) polygon([[34.4, 2.4], [26.7, 2.4], [26.7, 19.8], [24.3, 22.2], [24.3, 46], [34.4, 46]]); }
    ext(DEEP - 1, WALL + 1) window2();
}
module shell() difference(){
    union(){ import("base/shell.stl", convexity = 12);
        ext(WALL, PADY) offset(delta = 0.02) old_window2();
        for (p = concat(T, O)) cy(p, 11, WALL, PADY);
        bosses(); }
    ext(WALL - 0.01, PADY + 2) window2();
    for (p = concat(T, O)) { cy(p, INS_D, HOLE_Y, PADY + 1); translate([p[0], PADY + 0.001, p[1]]) rotate([90, 0, 0]) cylinder(d1 = INS_D + 0.8, d2 = INS_D, h = 0.5); }
}
module optics_insert() difference(){
    union(){ import("base/optics_insert.stl", convexity = 12);
        for (s = [-1, 1]) { ext(DEEP, -53.8) polygon([[s*18, 12.5], [s*18, 21.9], [s*24, 21.9], [s*26.4, 19.5], [s*26.4, 2.42], [s*24 - s*0.5, 2.42], [s*23.5, 12.5]]);
            intersection(){ cy([s*21.45, 15], 9.9, -53.9, PADY - 0.05); ext(-60, -50) polygon([[s*16.6, 0], [s*30, 0], [s*30, 30], [s*16.6, 30]]); }
            ext(DEEP, -53.8) translate([s*20 - 2.5, 14.5]) square([5, 7]);
        }
    }
    for (s = [-1, 1]) {
        difference(){ ext(-53.8, -51) translate([s*20 - 5, 12]) square([10, 12]); cy([s*21.45, 15], 9.9, -54, -50); }
        rotate([90, 0, 90]) translate([0, 0, s > 0 ? 17.65 : -40]) linear_extrude(22.35) polygon([[-50, 23.4 - 3.5], [DEEP - 0.4, 34], [DEEP - 0.4, 40], [-50, 40]]);
        cy([s*21.45, 15], INS_D, HOLE_Y, -50); translate([s*21.45, PADY - 0.049, 15]) rotate([90, 0, 0]) cylinder(d1 = INS_D + 0.8, d2 = INS_D, h = 0.5);
    }
}
module tower() difference(){ import("base/tower.stl", convexity = 12);
    for (s = [-1, 1]) translate([s > 0 ? 17.65 : -27.65, DEEP - 0.4, 33]) cube([10, 20, 4.5]); }
module bolt(p) difference(){ union(){ cy(p, 7.0, SEAT, SEAT + 4); cy(p, 4.0, SEAT - BOLT_L, SEAT + 0.01); } translate([p[0], SEAT + 4.01, p[1]]) rotate([90, 0, 0]) cylinder(d = 3/cos(30), h = 2.1, $fn = 6); }
module insert(p, y) difference(){ cy(p, 5.6, y - INS_L, y); cy(p, 3.95, y - INS_L - 1, y + 1); }
if (MODE == "chassis") chassis();
if (MODE == "shell") shell();
if (MODE == "optics_insert") optics_insert();
if (MODE == "tower") tower();
if (MODE == "bolts") for (p = ALL) bolt(p);
if (MODE == "inserts") { for (p = concat(T, O)) insert(p, PADY - 0.1); for (p = M) insert(p, PADY - 0.15); }
