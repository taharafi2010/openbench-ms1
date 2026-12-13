// Open Bench MS1: phone head
// Copyright 2026 Open Bench. SPDX-License-Identifier: CERN-OHL-S-2.0
// Set MODE to a *_print name listed at the end of the file. The shell, optics insert and tower then get the bolted joint (../bolted_joint).
EJECTOR = false;
MODE = "assembly";
$fn = 72;
TH = 30.0; ZM = 18.0; YE = -73.10000000000001;
EP_SEAT = 49.0; SHIM = 5.0; EP_STEP = 44.0; CAM_D = 87.5; SHIMS = [0.5, 1.0, 1.0, 2.0, 2.0, 4.0];
EP_HEAD_D = 34.1; EP_HEAD_H = 29.5; EP_BARREL_D = 23.2; EP_BARREL_L = 20.0;
C = [0.0, -116.8500, 93.7772];
H_GLASS = 0.0; H_PLAT = 2.11; H_BACK = 4.89; H_TOP = 7.49; H_BOT = -3.0; BZ = 4.5; H_FACE = 13.24; REV = 1.0;
COL_D = 21.0; COL_CL = 0.2; COL_SEAT = -2.0; COL_GAP = 0.3; COL_G = [-0.5, 0.0, 0.5, 1.0, 1.5, 2.0]; COL_NOM = 0.0;
FIT = 0.5; PLAT_FLOAT = 0.5; LENS_FLOOR = 1.0; CONE_UP = 2.0; CONE_M = 1.0; PL = 150.01; PW = 71.85; PT = 8.75; CAMX = 14.37; CAMY = 33.61;
FX0 = -85.24; FX1 = 132.76; YF = -180.3508; YC = -98.5114; ZC = 113.0138; YB = -51.2; ZB = 65.7024; K45 = 14.5024;
W = 2.4; FLOOR = 2.4; RC = 8; DXM = -19.24; DYM = 31.8;
PHONE = [[-14.180,14.370],[-14.783,14.375],[-15.617,14.391],[-16.605,14.405],[-17.669,14.407],[-18.730,14.386],[-19.710,14.330],[-20.631,14.255],[-21.559,14.173],[-22.484,14.067],[-23.398,13.923],[-24.290,13.722],[-25.150,13.450],[-25.992,13.106],[-26.827,12.704],[-27.640,12.246],[-28.417,11.736],[-29.145,11.176],[-29.810,10.570],[-30.416,9.905],[-30.976,9.177],[-31.486,8.400],[-31.944,7.587],[-32.346,6.752],[-32.690,5.910],[-32.962,5.050],[-33.163,4.158],[-33.307,3.244],[-33.413,2.319],[-33.495,1.391],[-33.570,0.470],[-33.626,-0.510],[-33.647,-1.571],[-33.645,-2.635],[-33.631,-3.623],[-33.615,-4.457],[-33.610,-5.060],[-33.610,-38.050],[-33.615,-38.653],[-33.631,-39.487],[-33.645,-40.475],[-33.647,-41.539],[-33.626,-42.600],[-33.570,-43.580],[-33.495,-44.501],[-33.413,-45.429],[-33.307,-46.354],[-33.163,-47.268],[-32.962,-48.160],[-32.690,-49.020],[-32.346,-49.862],[-31.944,-50.697],[-31.486,-51.510],[-30.976,-52.287],[-30.416,-53.015],[-29.810,-53.680],[-29.145,-54.286],[-28.417,-54.846],[-27.640,-55.356],[-26.827,-55.814],[-25.992,-56.216],[-25.150,-56.560],[-24.290,-56.832],[-23.398,-57.033],[-22.484,-57.177],[-21.559,-57.283],[-20.631,-57.365],[-19.710,-57.440],[-18.730,-57.496],[-17.669,-57.517],[-16.605,-57.515],[-15.617,-57.501],[-14.783,-57.485],[-14.180,-57.480],[96.970,-57.480],[97.573,-57.485],[98.407,-57.501],[99.395,-57.515],[100.459,-57.517],[101.520,-57.496],[102.500,-57.440],[103.421,-57.365],[104.349,-57.283],[105.274,-57.177],[106.188,-57.033],[107.080,-56.832],[107.940,-56.560],[108.782,-56.216],[109.617,-55.814],[110.430,-55.356],[111.207,-54.846],[111.935,-54.286],[112.600,-53.680],[113.206,-53.015],[113.766,-52.287],[114.276,-51.510],[114.734,-50.697],[115.136,-49.862],[115.480,-49.020],[115.752,-48.160],[115.953,-47.268],[116.097,-46.354],[116.203,-45.429],[116.285,-44.501],[116.360,-43.580],[116.416,-42.600],[116.437,-41.539],[116.435,-40.475],[116.421,-39.487],[116.405,-38.653],[116.400,-38.050],[116.400,-5.060],[116.405,-4.457],[116.421,-3.623],[116.435,-2.635],[116.437,-1.571],[116.416,-0.510],[116.360,0.470],[116.285,1.391],[116.203,2.319],[116.097,3.244],[115.953,4.158],[115.752,5.050],[115.480,5.910],[115.136,6.752],[114.734,7.587],[114.276,8.400],[113.766,9.177],[113.206,9.905],[112.600,10.570],[111.935,11.176],[111.207,11.736],[110.430,12.246],[109.617,12.704],[108.782,13.106],[107.940,13.450],[107.080,13.722],[106.188,13.923],[105.274,14.067],[104.349,14.173],[103.421,14.255],[102.500,14.330],[101.520,14.386],[100.459,14.407],[99.395,14.405],[98.407,14.391],[97.573,14.375],[96.970,14.370]];
module m4_pilot(depth, d = 3.4) let(lt = (4.6 - d)/2/tan(30)) union(){ translate([0, 0, -depth]) cylinder(d = d, h = depth + 0.5, $fn = 24);
    translate([0, 0, -0.6]) cylinder(d = 4.6, h = 1.1, $fn = 32); translate([0, 0, -0.6 - lt]) cylinder(d1 = d, d2 = 4.6, h = lt + 0.001, $fn = 32); }
module deckf() multmatrix([[1,0,0,C[0]],[0,cos(TH),-sin(TH),C[1]],[0,sin(TH),cos(TH),C[2]],[0,0,0,1]]) children();
module epf() multmatrix([[1,0,0,0],[0,cos(TH),-sin(TH),YE],[0,sin(TH),cos(TH),ZM],[0,0,0,1]]) children();
N2 = [0, sin(TH), cos(TH)]; EY2 = [0, cos(TH), -sin(TH)];
module mirf() multmatrix([[1,0,0,0],[0,EY2[1],N2[1],YE],[0,EY2[2],N2[2],ZM],[0,0,0,1]]) children();
module halfspace_h(h, up = true) deckf() translate([-500, -500, up ? h : h - 1000]) cube([1000, 1000, 1000]);
module behind45(k) translate([0, 0, 0]) multmatrix([[1,0,0,0],[0,1,0,0],[0,-1,1,k],[0,0,0,1]]) translate([-500, -500, 0]) cube([1000, 1000, 1000]);
module front45(k) multmatrix([[1,0,0,0],[0,1,0,0],[0,-1,1,k],[0,0,0,1]]) translate([-500, -500, -1000]) cube([1000, 1000, 1000]);
module profile2d(inset = 0) offset(r = -inset) offset(r = 3) offset(delta = -3)
    polygon([[YF, 0], [YF, 65.7638], [YC, ZC], [YB, ZB], [YB, 0]]);
module footprint(inset = 0) offset(r = RC - inset) offset(delta = -RC) translate([FX0, YF]) square([FX1 - FX0, YB - YF]);
module envelope(inset = 0) intersection(){
    rotate([90, 0, 90]) translate([0, 0, FX0 - 1]) linear_extrude(FX1 - FX0 + 2) profile2d(inset);
    translate([0, 0, -1]) linear_extrude(300) footprint(inset);
}
module env_outer() union(){ envelope(); translate([0, 0, 0]) linear_extrude(4) footprint(); }
module deck_region() intersection(){ envelope(); halfspace_h(H_BOT); front45(K45); }
SCREWS = [[40, -40], [62, -40], [50, 6], [122 + DXM, 2]];
module phone2d(grow = 0) offset(delta = grow) polygon(PHONE);
module bezel2d(g) phone2d(FIT + g);
module deck(){
    difference(){
        union(){
            deck_region();
            deckf() hull(){
                translate([0, 0, H_TOP - 0.5]) linear_extrude(H_FACE - 1.0 - H_TOP + 0.5) bezel2d(BZ);
                translate([0, 0, H_FACE - 0.01]) linear_extrude(0.01) bezel2d(BZ - 1.0);
            }
        }
        deckf(){
            translate([0, 0, H_BACK]) linear_extrude(20) phone2d(FIT);
            hull(){ translate([0, 0, H_FACE - 0.6]) linear_extrude(0.01) phone2d(FIT); translate([0, 0, H_FACE]) linear_extrude(1) phone2d(FIT + 0.6); }
            translate([0, 0, H_PLAT - PLAT_FLOAT]) linear_extrude(20) intersection(){ phone2d(FIT); translate([-CAMY - 5, -100]) square([57 + 5, 200]); }
            translate([0, 0, H_GLASS - LENS_FLOOR]) linear_extrude(20) offset(r = 6) offset(delta = -6)
                translate([4 - CAMY, CAMX - 68]) square([44 - 4, 68 - 4]);
            translate([0, 0, H_BOT - 1]) cylinder(d1 = 5 + CONE_M + 2*(CONE_UP - H_BOT + 1), d2 = 5 + CONE_M + 2*(CONE_UP + 0.01), h = -(H_BOT - 1) + 0.01, $fn = 96);
            translate([0, 0, COL_SEAT]) cylinder(d = COL_D + 2*COL_CL, h = 20, $fn = 96);
            translate([-2, 0, COL_SEAT + 0.6]) cube([4, COL_D/2 + COL_CL + 2.5, 20]);
            translate([0, 0, H_TOP - REV]) linear_extrude(REV + 1) difference(){ bezel2d(BZ + REV); bezel2d(BZ); }
            for (e = [[CAMX + FIT, 1], [CAMX - PW - FIT, -1]]) hull(){
                translate([-8 + DXM, min(e[0], e[0] + e[1]*1.0) , H_BACK + 2.6]) cube([136, 1.0, 3.5]);
                translate([-8 + DXM, e[0] - (e[1] > 0 ? 0.01 : 0), H_BACK + 2.6]) cube([136, 0.01, 3.5 + 1.0]);
            }
            translate([PL - CAMY - 1.5, CAMX - PW/2 - 7, H_BACK]) cube([40, 14, 20]);
            for (p = SCREWS) translate([p[0], p[1], 0]) { translate([0, 0, -20]) cylinder(d = 4.5, h = 40, $fn = 32); translate([0, 0, H_BACK - 4.0]) cylinder(d = 8.5, h = 20, $fn = 48); }
        }
        if (EJECTOR) ejector_deck_cuts();
        keys_deck_cuts(); keys_deck_pilots();
    }
}
LIN_R = 10.55;
module teardrop_y(r, y0, y1) translate([0, y0, ZM]) rotate([-90, 0, 0]) linear_extrude(y1 - y0)
    union(){ circle(r); intersection(){ rotate(45) square(2*r, center = true); translate([-2*r, -2*r]) square([4*r, 2*r]); } };
ULN_HX = 30; ULN_HY = 27; ULN = [[20 + DXM, -200 + DYM], [58 + DXM, -200 + DYM], [96 + DXM, -200 + DYM]];
ESP_L = 51.5; ESP_WD = 28.3; ESP_ROW = 25.4; ESP_YC = -152 + DYM;
ESP_X1 = FX1 - W - 1.0;
ESP_X0 = ESP_X1 - ESP_L;
RAIL_H = 13.6; RAIL_W = 4; SLOT_W = 1.5; SLOT_D = 7;
RAIL_X1 = FX1 - 8 - 0.6;
ESP_SP = 2.5; ESP_PCB = 1.6;
ESP_Z0 = FLOOR + RAIL_H + ESP_SP;
USB_Z = ESP_Z0 + ESP_PCB + 1.6;
USB_W = 13; USB_H = 7.5; USB_R = 2;
PEGS = [[-20, -126.5 + DYM], [20, -126.5 + DYM], [-20, -91.6 + DYM]];
module boss1(p, extra = 0) intersection(){
        deckf() translate([p[0], p[1], 0]) translate([0, 0, -200]) cylinder(d = 12 + extra, h = 200 + H_BOT);
        translate([-500, -500, 0]) cube([1000, 1000, 1000]);
    }
module bosses(extra = 0) for (p = SCREWS) boss1(p, extra);
ROOT_R = 7; ROOT_F = 15; ROOT_H = 14; FIN_H = 30; FIN_T = 3.0;
module bsec(p, z) projection(cut = true) translate([0, 0, -z]) boss1(p);
module boss_roots() for (p = SCREWS) {
    hull(){ translate([0, 0, FLOOR - 0.5]) linear_extrude(0.5) offset(r = ROOT_R, $fn = 48) bsec(p, FLOOR + 0.1);
            translate([0, 0, FLOOR + ROOT_H]) linear_extrude(0.01) bsec(p, FLOOR + ROOT_H); }
    for (a = [0, 90, 180, 270]) hull(){
        translate([0, 0, FLOOR - 0.5]) linear_extrude(0.5) intersection(){ offset(r = ROOT_F, $fn = 48) bsec(p, FLOOR + 0.1); fin_strip(p, a, FLOOR + 0.1); }
        translate([0, 0, FLOOR + FIN_H]) linear_extrude(0.01) intersection(){ bsec(p, FLOOR + FIN_H); fin_strip(p, a, FLOOR + FIN_H); } }
}
module fin_strip(p, a, z) translate(boss_xy(p, z)) rotate(a) translate([0, -FIN_T/2]) square([40, FIN_T]);
function boss_xy(p, z) = [p[0] + C[0], C[1] + p[1]*cos(TH) - ((z - C[2] - p[1]*sin(TH))/cos(TH))*sin(TH)];
RIM_H = 2.0; RIM_W = 1.6; RIM_G = 0.25;
PB_I = 5; PB_H = 5; PB_TOP = 10; PB_IN = 3;
module fp_pb(i) offset(r = RC - i) offset(delta = -RC) translate([FX0, YF]) square([FX1 - FX0, YB + i - YF]);
module pb_solid(i, top) union(){ translate([0, 0, -1]) linear_extrude(PB_H + 1) fp_pb(PB_I + i);
    hull(){ translate([0, 0, PB_H]) linear_extrude(0.01) fp_pb(PB_I + i); translate([0, 0, PB_TOP]) linear_extrude(0.01) fp_pb(i); }
    translate([0, 0, PB_TOP]) linear_extrude(top - PB_TOP) fp_pb(i); }
module plinth_cut() difference(){ translate([FX0 - 20, YF - 20, -1]) cube([FX1 - FX0 + 40, YB - YF + 40, PB_TOP + 1 - 0.001]); pb_solid(0, PB_TOP); }
module plinth_ring() intersection(){ difference(){ pb_solid(0, PB_TOP + 0.6); pb_solid(PB_IN, PB_TOP + 1); } translate([-500, -500, FLOOR]) cube([1000, 1000, PB_TOP + 0.6 - FLOOR]); }
module sled_room() union(){ pb_solid(PB_IN + 0.3, PB_TOP + 0.6); translate([0, 0, PB_TOP]) linear_extrude(300) footprint(W + 0.3); }
FB_Z = 36; FB_GAP = [-49.95, 37.95];
FB_PEGS = concat([for (x = [-40, 0, 40, 80, 120]) [x + DXM, YF, -90]], [for (y = [-190, -150, -110]) [FX1, y + DYM, 0]],
                 [for (y = [-190, -150, -110]) [FX0, y + DYM, 180]], [for (x = [-70, 40, 75, 110]) [x, YB, 90]]   );
FB_DS = 1.8/sqrt(2);
module fb_at(p) translate([p[0], p[1], 0]) rotate([0, 0, p[2]]) children();
module fb_diamond(x0, x1) translate([x0, 0, FB_Z + 2]) rotate([45, 0, 0]) translate([0, -FB_DS/2, -FB_DS/2]) cube([x1 - x0, FB_DS, FB_DS]);
module fb_groove() union(){ translate([0, 0, FB_Z]) linear_extrude(4) difference(){ footprint(-1); footprint(1.0); }
    for (p = FB_PEGS) fb_at(p) fb_diamond(-2.05, -0.9); }
module front_band() union(){
    difference(){ translate([0, 0, FB_Z + 0.05]) linear_extrude(3.9) difference(){ footprint(0); footprint(0.95); }
        translate([FB_GAP[0], YB - 10, FB_Z - 1]) cube([FB_GAP[1] - FB_GAP[0], 20, 6]); }
    for (p = FB_PEGS) fb_at(p) fb_diamond(-1.85, -0.9); }
BOSS_GAP = 0.3;
module shell_raw(){
    difference(){ env_outer(); intersection(){ envelope(-1); halfspace_h(H_BOT); front45(K45 + 1); }
        intersection(){
            translate([0, 0, FLOOR - 1]) linear_extrude(300) footprint(W);
            union(){ envelope(W); intersection(){ halfspace_h(H_BOT - 4); front45(K45 - W*sqrt(2)); }
                    translate([0, 0, FLOOR - 1]) linear_extrude(ZB - 12) footprint(W); }
        }
    }
}
BW_Z0 = 6;
module back_window() translate([0, YB + 1, 0]) rotate([90, 0, 0]) linear_extrude(W + 3) union(){
    translate([-38.2, -1]) square([25.75 + 38.2, BW_Z0 + 1.01]);
    polygon([[-38.2, BW_Z0], [25.75, BW_Z0], [32, BW_Z0 + 6.25], [32, 22], [14, 40], [-26, 40], [-44, 22], [-44, BW_Z0 + 5.8]]);
}
RG = 14; RG_Y0 = -88.9;
module roof_gusset(sx) let(xw = sx < 0 ? FX0 + W : FX1 - W, kin = K45 - W*sqrt(2), y0 = YB - W)
    intersection(){
        multmatrix([[-sx, 0, 0, xw], [0, -1/sqrt(2), 1/sqrt(2), y0], [0, -1/sqrt(2), -1/sqrt(2), kin - y0], [0, 0, 0, 1]])
            translate([0, 0, -150]) linear_extrude(300) polygon([[-0.5, -0.5], [RG, -0.5], [-0.5, RG]]);
        envelope(W - 0.5); halfspace_h(H_BOT - 0.6, false);
        translate([-500, -500, FLOOR]) cube([1000, 500 + YB - W + 0.5, 1000]);
    }
module dpad_keepout() hull() for (d = [0, 60], dx = [-0.6, 0.6], dy = [-0.6, 0.6]) translate([dx, dy - d*sin(TH), d*cos(TH) - 0.6]) switch_plate();
module roof_gussets() { difference(){ roof_gusset(-1); translate([FX0, -300, 0]) cube([W + 5.5, 300 + RG_Y0, 200]); dpad_keepout(); } roof_gusset(1); }
LIP_W = 4.5; LIP_U = 7.0;
module lip_void() hull(){
    intersection(){ translate([0, 0, FLOOR - 1]) linear_extrude(300) footprint(W + LIP_W); halfspace_h(H_BOT + 1, false); }
    intersection(){ translate([0, 0, FLOOR - 1]) linear_extrude(300) footprint(W); halfspace_h(H_BOT - LIP_U, false); }
}
module rim_lip() difference(){
    intersection(){ translate([0, 0, FLOOR]) linear_extrude(300) footprint(W - 0.4); halfspace_h(H_BOT, false); halfspace_h(H_BOT - LIP_U - 0.5); front45(K45 - W*sqrt(2) + 0.4); }
    lip_void();
    rim_lip_keepout();
}
module undeck() multmatrix([[1,0,0,0],[0,cos(TH),sin(TH),0],[0,-sin(TH),cos(TH),0],[0,0,0,1]]) translate(-C) children();
module rim_lip_keepout() {
    deckf() translate([0, 0, -300]) linear_extrude(600) offset(delta = 1.2) projection() undeck() union(){ keys(); switch_plate(); enc_bracket(); encoder(); wheel(); if (EJECTOR) { lever(); bracket(); } }
    if (EJECTOR) hull(){ button(); translate([-40, 0, 0]) button(); }
}
module shell(){
    difference(){
        union(){ intersection(){ shell_raw(); translate([-500, -500, FLOOR]) cube([1000, 1000, 1000]); } if (EJECTOR) button_guide(); side_pad(); side_bosses(); plinth_ring(); roof_gussets(); rim_lip(); }
        neck_pocket();
        side_cuts(); side_pilots(); plinth_cut(); fb_groove();
        if (EJECTOR) button_bore();
        back_window();
        translate([FX1 - W - 1, ESP_YC, USB_Z]) rotate([0, 90, 0]) linear_extrude(W + 2) offset(r = USB_R, $fn = 24) square([USB_H - 2*USB_R, USB_W - 2*USB_R], center = true);
    }
}
FEET_D = 10.4; FEET_DEPTH = 0.8;
module foot_pockets(pts) for (p = pts) translate([p[0], p[1], -1]) cylinder(d = FEET_D, h = 1 + FEET_DEPTH, $fn = 48);
SLED_FEET = [[-53 + DXM, -199.5 + DYM], [43 + DXM, -199.5 + DYM], [139 + DXM, -199.5 + DYM], [-53 + DXM, -95.7 + DYM], [43 + DXM, -95.7 + DYM], [139 + DXM, -95.7 + DYM]];
module rim2d() difference(){ fp_pb(PB_I + PB_IN + RIM_G); fp_pb(PB_I + PB_IN + RIM_G + RIM_W); translate([-500, YB - W - 8]) square([1000, 100]); }
POST_E = 4; WEB_T = 5; WIN_W = 30; WIN_H0 = -90; WIN_H1 = -30;
module post_cap() intersection(){ children(); halfspace_h(H_BOT - BOSS_GAP, false); translate([-500, -500, 0]) cube([1000, 1000, 1000]); }
module post_web(a, b) post_cap() hull(){ boss1(a, WEB_T - 12); boss1(b, WEB_T - 12); }
module sled_posts() union(){ for (p = SCREWS) post_cap() boss1(p, POST_E); post_web(SCREWS[0], SCREWS[1]); post_web(SCREWS[2], SCREWS[3]); }
module post_window() let(a = SCREWS[2], b = SCREWS[3]) deckf() translate([(a[0] + b[0])/2, (a[1] + b[1])/2, (WIN_H0 + WIN_H1)/2]) rotate([0, 0, atan2(b[1] - a[1], b[0] - a[0])]) rotate([90, 0, 0])
    linear_extrude(40, center = true) scale([WIN_W/(WIN_H1 - WIN_H0), 1]) rotate(45) square((WIN_H1 - WIN_H0)/sqrt(2), center = true);
module boss_root_cones() for (p = SCREWS) hull(){ translate([0, 0, FLOOR - 0.5]) linear_extrude(0.5) offset(r = ROOT_R, $fn = 48) bsec(p, FLOOR + 0.1);
    translate([0, 0, FLOOR + ROOT_H]) linear_extrude(0.01) bsec(p, FLOOR + ROOT_H); }
CB_T = 2.4; CB_X = 20; CB_Y0 = -86; CB_CL = 0.1;
module corner_braces() intersection(){
    difference(){ envelope(W + CB_CL); envelope(W + CB_CL + CB_T); }
    union(){ translate([FX0 - 1, CB_Y0, 0]) cube([CB_X + W + 1, 100, 200]); translate([FX1 - W - CB_X, CB_Y0, 0]) cube([CB_X + W + 1, 100, 200]); }
    union(){ pb_solid(PB_IN + 0.3, PB_TOP + 0.6); translate([0, 0, PB_TOP + 0.6]) linear_extrude(300) footprint(W + CB_CL); }
    halfspace_h(H_BOT - 1.0, false);
    translate([-500, -500, FLOOR - 0.01]) cube([1000, 1000, 1000]);
}
module sled(){
    difference(){
        union(){
            hull(){ linear_extrude(0.01) fp_pb(PB_I + 0.8); translate([0, 0, 0.8]) linear_extrude(FLOOR - 0.8) fp_pb(PB_I); }
            translate([0, 0, FLOOR - 0.01]) linear_extrude(RIM_H + 0.01) rim2d();
            intersection(){ union(){ sled_posts(); boss_root_cones(); } sled_room(); translate([0, 0, -1]) linear_extrude(300) footprint(W + 0.3); union(){ envelope(W + 0.3); translate([-500, -500, -1]) cube([1000, 1000, FLOOR + 2]); } halfspace_h(H_BOT - BOSS_GAP, false); }
            for (p = PEGS) translate([p[0], p[1], FLOOR - 0.01]) cylinder(d = 3.0, h = 2.01);
            for (b = ULN, dx = [-1, 1], dy = [-1, 1]) translate([b[0] + 17.5 + dx*ULN_HX/2, b[1] + 16 + dy*ULN_HY/2, FLOOR - 1]) {
                cylinder(d = 5.4, h = 6); translate([0, 0, 5.99]) cylinder(d = 2.8, h = 2.6); }
            esp_mount();
        }
        esp_slots();
        post_window();
        foot_pockets(SLED_FEET);
        for (p = SCREWS) deckf() translate([p[0], p[1], H_BOT - BOSS_GAP]) m4_pilot(10);
    }
}
module base(){ shell(); sled(); }
OPT_Y1 = YB - W - 0.2;
NB_D = 8.5; NB_Y1 = YB - 1.0;
BLK_Y0 = -134 + DYM; BLK_TOP = 34; BLK = 24;
module mirror2() mirf() translate([-16, -19.9, -0.6]) cube([32, 39, 1.1]);
module optics_insert(){
    difference(){
        union(){
            translate([-BLK, BLK_Y0, FLOOR + 0.02]) cube([2*BLK, OPT_Y1 - BLK_Y0, BLK_TOP - FLOOR - 0.02]);
            for (x = [-20, 20]) translate([x, OPT_Y1 - 0.01, ZM]) rotate([-90, 0, 0]) cylinder(d = NB_D, h = NB_Y1 - OPT_Y1 + 0.01, $fn = 40);
        }
        translate([-14, YE, ZM - 11]) cube([28, OPT_Y1 - YE + 1, 40]);
        mirf(){
            translate([-16.5, -60, -0.6]) cube([33, 60 + 19.1, 60]);
            translate([-16.5, 19.0, 0.4]) cube([33, 20, 60]);
            translate([-10, -10, -10]) cube([20, 20, 9.4]);
        }
        epf() translate([0, 0, -5]) cylinder(r = 12.6, h = 80);
        for (p = PEGS) translate([p[0], p[1], FLOOR - 0.1]) cylinder(d = 3.4, h = 2.6, $fn = 24);
        for (x = [-20, 20]) translate([x, NB_Y1, ZM]) rotate([-90, 0, 0]) m4_pilot(8);
        for (x = [-20, 20]) translate([x, -120 + DYM, BLK_TOP]) m4_pilot(8);
    }
}
D_TOP = CAM_D + H_BOT - 0.3;
D_HB = EP_SEAT + EP_HEAD_H + 0.5;
CONE_L = (EP_HEAD_D + 0.6 - 24)/2/tan(20);
module tower(){
    difference(){
        union(){
            translate([-BLK, BLK_Y0, BLK_TOP]) cube([2*BLK, OPT_Y1 - BLK_Y0, 3]);
            intersection(){
                epf() translate([0, 0, 10]) cylinder(d = 38.4, h = D_TOP - 10);
                translate([-100, -300, BLK_TOP]) cube([200, 400, 200]);
                front45(K45 - W*sqrt(2) - 0.7);
            }
        }
        epf(){
            translate([0, 0, -5]) cylinder(d = EP_BARREL_D + 0.8, h = EP_STEP + 5);
            translate([0, 0, EP_STEP]) cylinder(d = EP_HEAD_D + 0.8, h = 60);
            translate([0, 0, D_HB - 0.02]) cylinder(d = EP_HEAD_D + 0.6, h = 50);
        }
        for (x = [-20, 20]) translate([x, -120 + DYM, BLK_TOP - 1]) cylinder(d = 4.5, h = 5, $fn = 24);
        for (x = [-20, 20]) translate([x, -120 + DYM, BLK_TOP + 3 - 0.01]) {
            cylinder(d = 10, h = 5, $fn = 48);
            translate([0, 0, 5 - 0.01]) cylinder(d1 = 10, d2 = 5, h = 2.5, $fn = 48);
            cylinder(d = 5, h = 120, $fn = 32);
        }
    }
}
module shim_ring(t) difference(){ cylinder(d = EP_HEAD_D + 0.2, h = t); translate([0, 0, -1]) cylinder(d = EP_BARREL_D + 1.0, h = t + 2); }
module shims() { shim_ring(4.0); translate([0, 0, 4.0]) shim_ring(1.0); }
module eyepiece() epf(){ translate([0, 0, EP_SEAT - 20.0]) cylinder(d = 23.2, h = 20.0); translate([0, 0, EP_SEAT]) cylinder(d = 34.1, h = 29.5); }
module phone() deckf(){
    translate([0, 0, H_BACK]) linear_extrude(PT) phone2d();
    translate([0, 0, H_PLAT]) linear_extrude(H_BACK - H_PLAT + 0.01) intersection(){ phone2d(-0.3); translate([-CAMY, -100]) square([48, 200]); }
    for (c = [[0, 0], [-19.24, 0], [-9.62, -18.12]]) translate([c[0], c[1], H_GLASS]) cylinder(d = 16.58, h = H_PLAT + 0.01);
}
module esp_mount() {
    for (sy = [-1, 1]) translate([ESP_X0 + 1.5, ESP_YC + sy*ESP_ROW/2 - RAIL_W/2, FLOOR - 0.01]) cube([RAIL_X1 - ESP_X0 - 1.5, RAIL_W, RAIL_H + 0.01]);
    translate([ESP_X0 - 0.8 - 2.4, ESP_YC - 6, FLOOR - 0.01]) cube([2.4, 12, ESP_Z0 + ESP_PCB + 1 - FLOOR + 0.01]);
}
module esp_slots() for (sy = [-1, 1]) translate([ESP_X0 + 2.5, ESP_YC + sy*ESP_ROW/2 - SLOT_W/2, FLOOR + RAIL_H - SLOT_D]) cube([RAIL_X1 + 1 - ESP_X0 - 2.5, SLOT_W, SLOT_D + 1]);
module electronics(){
    for (b = ULN) translate([b[0], b[1], FLOOR + 5]) cube([35, 32, 18]);
}
module esp32(){
    translate([ESP_X0, ESP_YC - ESP_WD/2, ESP_Z0]) cube([ESP_L, ESP_WD, ESP_PCB]);
    translate([ESP_X0, ESP_YC - 9, ESP_Z0 + ESP_PCB]) cube([25.5, 18, 3.2]);
    translate([ESP_X1 - 7.3 + 0.7, ESP_YC - 4.5, ESP_Z0 + ESP_PCB]) cube([7.3, 9, 3.2]);
    for (sy = [-1, 1]) translate([ESP_X0 + 8, ESP_YC + sy*ESP_ROW/2 - 1.25, ESP_Z0 - ESP_SP]) cube([35.56 + 2.54, 2.5, ESP_SP]);
}
if (MODE == "assembly"){
    color([0.95, 0.95, 0.93]) shell(); color([0.85, 0.85, 0.83]) sled(); color([0.95, 0.95, 0.93]) deck();
    color([0.15, 0.15, 0.15]) { optics_insert(); tower(); } if (EJECTOR) color([0.95, 0.95, 0.93]) ejector(); color([0.97, 0.97, 0.96]) keys(); color([0.15, 0.15, 0.15]) { switch_plate(); enc_bracket(); } color([0.6, 0.6, 0.6]) encoder();
    color([0.4, 0.6, 0.9]) mirror2(); color([0.3, 0.3, 0.3]) eyepiece(); color([0.1, 0.1, 0.12]) phone(); color([0.15, 0.15, 0.15]) collar();
}
if (MODE == "base") base();
if (MODE == "shell") shell();
if (MODE == "sled") sled();
if (MODE == "deck") deck();
if (MODE == "optics_insert") optics_insert();
if (MODE == "tower") tower();
if (MODE == "shims") epf() translate([0, 0, EP_STEP]) shims();
if (MODE == "phone") phone();
if (MODE == "mirror2") mirror2();
if (MODE == "eyepiece") eyepiece();
if (MODE == "electronics") electronics();
if (MODE == "shell_print") translate([0, 0, -FLOOR]) shell();
if (MODE == "front_band") front_band();
if (MODE == "esp32") esp32();
if (MODE == "front_band_print") translate([-FX0 + 0.5, -YF + 0.5, -FB_Z - 0.05]) front_band();
if (MODE == "sled_print") sled();
if (MODE == "deck_print") translate([0, 0, -H_BOT]) multmatrix([[1,0,0,0],[0,cos(TH),sin(TH),0],[0,-sin(TH),cos(TH),0],[0,0,0,1]]) translate(-C) deck();
if (MODE == "insert_print") translate([0, 0, -FLOOR - 0.02]) optics_insert();
if (MODE == "tower_print") translate([0, 0, -BLK_TOP]) tower();
if (MODE == "shims_print") for (i = [0:5]) translate([(i % 3)*37, floor(i/3)*37, 0]) shim_ring(SHIMS[i]);
TL = CAMX - PW/2;
LV_T = 6;
LP = [118.7600, -8.0000];
LTIP = [88.7600, 2.3900];
LIN = [118.7600, -20.0000];
B_BACK = 121.3100; B_TRAVEL = 2.5000; PRESS_ANG = 11.7807;
LEAF = [[101.8312,-13.5005],[101.9298,-13.7951],[102.0335,-14.0880],[102.1423,-14.3789],[102.2561,-14.6680],[102.3750,-14.9550],[102.4989,-15.2399],[102.6277,-15.5226],[102.7615,-15.8030],[102.9001,-16.0810],[103.0435,-16.3566],[103.1918,-16.6296],[103.3447,-16.9000],[103.5024,-17.1677],[103.6647,-17.4326],[103.8317,-17.6946],[104.0031,-17.9536],[104.1791,-18.2097],[104.3595,-18.4626],[104.5443,-18.7123],[104.7334,-18.9588],[104.9268,-19.2019],[105.1244,-19.4416],[105.3262,-19.6779],[105.5320,-19.9105],[105.7419,-20.1396],[105.9558,-20.3649],[106.1735,-20.5865],[106.3951,-20.8042],[106.6204,-21.0181],[106.8495,-21.2280],[107.0821,-21.4338],[107.3184,-21.6356],[107.5581,-21.8332],[107.8012,-22.0266],[108.0477,-22.2157],[108.2974,-22.4005],[108.5503,-22.5809],[108.8064,-22.7569],[109.0654,-22.9283],[109.3274,-23.0953],[109.5923,-23.2576],[109.8600,-23.4153],[110.1304,-23.5682],[110.4034,-23.7165],[110.6790,-23.8599],[110.9570,-23.9985],[111.2374,-24.1323],[111.5201,-24.2611],[111.8050,-24.3850],[112.0920,-24.5039],[112.3811,-24.6177],[112.6720,-24.7265],[113.2193,-23.2230],[112.9544,-23.1240],[112.6914,-23.0204],[112.4302,-22.9122],[112.1709,-22.7994],[111.9136,-22.6822],[111.6584,-22.5605],[111.4054,-22.4343],[111.1546,-22.3038],[110.9061,-22.1688],[110.6600,-22.0296],[110.4164,-21.8861],[110.1753,-21.7384],[109.9368,-21.5865],[109.7011,-21.4304],[109.4681,-21.2703],[109.2379,-21.1061],[109.0106,-20.9379],[108.7863,-20.7658],[108.5650,-20.5898],[108.3468,-20.4099],[108.1318,-20.2263],[107.9201,-20.0389],[107.7116,-19.8479],[107.5065,-19.6533],[107.3049,-19.4551],[107.1067,-19.2535],[106.9121,-19.0484],[106.7211,-18.8399],[106.5337,-18.6282],[106.3501,-18.4132],[106.1702,-18.1950],[105.9942,-17.9737],[105.8221,-17.7494],[105.6539,-17.5221],[105.4897,-17.2919],[105.3296,-17.0589],[105.1735,-16.8232],[105.0216,-16.5847],[104.8739,-16.3436],[104.7304,-16.1000],[104.5912,-15.8539],[104.4562,-15.6054],[104.3257,-15.3546],[104.1995,-15.1016],[104.0778,-14.8464],[103.9606,-14.5891],[103.8478,-14.3298],[103.7396,-14.0686],[103.6360,-13.8056],[103.5370,-13.5407],[103.4426,-13.2742],[103.3529,-13.0061]];
LEAF_ROOT = [112.9457, -23.9748]; LEAF_BUMP = [101.8312, -13.5005]; BUMP_R = 0.8000;
PITCH_FREE = [[102.3290,-14.3073],[102.2478,-14.0917],[102.1695,-13.8750],[102.0940,-13.6573],[102.0214,-13.4387],[102.0250,-13.4174],[102.0286,-13.3960],[102.0323,-13.3747],[102.0359,-13.3534],[102.0858,-13.2294],[102.1365,-13.1061],[102.1881,-12.9836],[102.2406,-12.8619],[102.2343,-12.8403],[102.2279,-12.8187],[102.2216,-12.7970],[102.2154,-12.7754],[102.1191,-12.6932],[102.0233,-12.6101],[101.9279,-12.5259],[101.8328,-12.4408],[101.7295,-11.9162],[101.6423,-11.3894],[101.5715,-10.8610],[101.5169,-10.3314],[101.5341,-10.2717],[101.5516,-10.2121],[101.5693,-10.1526],[101.5871,-10.0934],[101.5075,-10.0595],[101.4279,-10.0253],[101.3484,-9.9907],[101.2690,-9.9557],[101.2633,-9.9038],[101.2577,-9.8519],[101.2523,-9.8000],[101.2470,-9.7480],[101.3772,-9.6661],[101.5077,-9.5853],[101.6386,-9.5055],[101.7698,-9.4267],[101.7536,-9.2190],[101.7400,-9.0112],[101.7289,-8.8032],[101.7204,-8.5950],[109.7655,-8.3141],[110.3578,-11.2253]];
DET_SECT = [[94.2936,-9.2822],[94.3075,-9.5241],[94.3237,-9.7659],[94.3424,-10.0075],[94.3634,-10.2489],[94.3869,-10.4901],[94.4127,-10.7310],[94.4409,-10.9717],[94.4715,-11.2120],[94.5044,-11.4521],[94.5397,-11.6918],[94.5774,-11.9312],[94.6175,-12.1701],[94.6599,-12.4087],[94.7047,-12.6468],[94.7518,-12.8845],[94.8013,-13.1217],[94.8532,-13.3584],[94.9073,-13.5946],[94.9638,-13.8302],[95.0226,-14.0653],[95.0838,-14.2998],[95.1472,-14.5336],[95.2130,-14.7668],[95.2811,-14.9994],[95.3515,-15.2312],[95.4241,-15.4624],[95.4991,-15.6928],[95.5763,-15.9225],[95.6558,-16.1514],[95.7375,-16.3795],[104.6646,-13.1303],[104.6146,-12.9906],[104.5659,-12.8505],[104.5186,-12.7099],[104.4727,-12.5688],[104.4282,-12.4273],[104.3852,-12.2853],[104.3435,-12.1429],[104.3032,-12.0002],[104.2644,-11.8570],[104.2269,-11.7134],[104.1909,-11.5695],[104.1563,-11.4253],[104.1232,-11.2807],[104.0914,-11.1357],[104.0611,-10.9905],[104.0323,-10.8450],[104.0049,-10.6992],[103.9789,-10.5531],[103.9544,-10.4068],[103.9313,-10.2603],[103.9096,-10.1135],[103.8895,-9.9665],[103.8707,-9.8194],[103.8535,-9.6720],[103.8377,-9.5245],[103.8233,-9.3769],[103.8104,-9.2291],[103.7990,-9.0812],[103.7891,-8.9331],[103.7806,-8.7850]];
BOLT2 = [98.0929, -13.9262]; PEG2 = [97.2988, -10.4452];
module in_sh(t0, t1) deckf() translate([0, t1, 0]) rotate([90, 0, 0]) linear_extrude(t1 - t0) children();
module lever2d() difference(){
    union(){
        hull(){ translate(LP) circle(r = 4.5); translate(LTIP) circle(r = 2); }
        translate(LP) circle(r = 4.5);
        hull(){ translate([LP[0] - 2, LP[1] - 2]) circle(r = 2); translate([LP[0] - 2, -16]) circle(r = 2); }
        hull(){ translate([LP[0] - 2, -16]) circle(r = 2); translate(LIN) circle(r = 2.5); }
        hull(){ translate(LIN) circle(r = 2.5); translate(LEAF_ROOT) circle(r = 1.3); }
        polygon(LEAF);
        translate(LEAF_BUMP) circle(r = BUMP_R, $fn = 32);
    }
    translate(LP) circle(d = 3.5, $fn = 32);
}
module lever(ang = 0) in_sh(TL - LV_T/2, TL + LV_T/2) translate(LP) rotate(-ang) translate(-LP) lever2d();
module det2d(adj = 0) difference(){ polygon(DET_SECT); offset(r = BUMP_R + adj, $fn = 32) polygon(PITCH_FREE); translate(BOLT2) circle(d = 3.4, $fn = 24); }
module det_block(adj = 0) { in_sh(TL - 3.3, TL + 3.3) det2d(adj); in_sh(TL + 3.29, TL + 5.8) translate(PEG2) circle(d = 3.0, $fn = 24); }
CHK = 5; EAR = 7; EAR_S = [116 + DXM, 128 + DXM];
module cheek2d() hull(){ translate(LP) circle(r = 4.5); translate(BOLT2) circle(r = 4.3); translate(PEG2) circle(r = 3.8); translate([EAR_S[0], -6]) square([142.5 + DXM - EAR_S[0], 3]); }
module cheek(side){
    t0 = side > 0 ? TL + 3.3 : TL - 3.3 - CHK; t1 = side > 0 ? TL + 3.3 + CHK : TL - 3.3;
    difference(){
        union(){
            in_sh(t0, t1) cheek2d();
            in_sh(side > 0 ? t1 - 0.01 : t0 - EAR, side > 0 ? t1 + EAR : t0 + 0.01) translate([EAR_S[0], -6]) square([EAR_S[1] - EAR_S[0], 3]);
        }
        for (c = [LP, BOLT2]) {
            deckf() translate([c[0], TL - 20, c[1]]) rotate([-90, 0, 0]) cylinder(d = 3.4, h = 40, $fn = 24);
            if (side > 0) deckf() translate([c[0], TL + 3.3 + CHK - 2.6, c[1]]) rotate([-90, 0, 0]) cylinder(d = 6.4, h = 5, $fn = 6);
        }
        if (side > 0) deckf() translate([PEG2[0], TL + 3.2, PEG2[1]]) rotate([-90, 0, 0]) cylinder(d = 3.3, h = 3, $fn = 24);
        deckf() translate([(EAR_S[0] + EAR_S[1])/2, TL + side*(3.3 + CHK + EAR/2), -10]) cylinder(d = 4.5, h = 20, $fn = 32);
    }
}
module bracket(adj = 0) { cheek(-1); cheek(1); det_block(adj); }
module ejector_deck_cuts(){
    deckf(){
        translate([104 + DXM, TL - LV_T/2 - 0.4, H_BOT - 1]) cube([135.5 - 104, LV_T + 0.8, H_BACK - H_BOT + 2]);
        translate([135.4 + DXM, TL - LV_T/2 - 0.4, H_BOT - 1]) cube([10, LV_T + 0.8, 1 + 3.5]);
        for (sg = [-1, 1]) translate([(EAR_S[0] + EAR_S[1])/2, TL + sg*(3.3 + CHK + EAR/2), H_BOT]) mirror([0, 0, 1]) m4_pilot(6.5);
    }
}
BA = 9; BB = 5; BR = 2.5; BCL = 0.25; B_FACE = FX1; G0 = 143.0 + DXM;
BC2 = [TL, LIN[1]];
VUP = [sin(TH), cos(TH)];
BW_C = [0, C[1] + TL*cos(TH) - LIN[1]*sin(TH), C[2] + TL*sin(TH) + LIN[1]*cos(TH)];
module ext_s(s0, s1) deckf() multmatrix([[0,0,1,s0],[1,0,0,0],[0,1,0,0],[0,0,0,1]]) linear_extrude(s1 - s0) children();
module rrect2(a, b, r) translate(BC2) offset(r = r) square([2*(a - r), 2*(b - r)], center = true);
function reach(a, b, k) = max([for (sa = [-1, 1], sb = [-1, 1]) let(c = [sa*a, sb*b]) k*(c*VUP) + abs(c[0]*VUP[1] - c[1]*VUP[0])]);
module peaked(a, b, r, top, bot) hull(){ rrect2(a, b, r); if (top) translate(BC2 + reach(a, b, 1)*VUP) circle(0.05); if (bot) translate(BC2 - reach(a, b, -1)*VUP) circle(0.05); }
module button(press = 0) translate([-press, 0, 0]) {
    ext_s(B_BACK, B_BACK + 0.7) rrect2(BA + BCL + 1.5, BB + BCL + 1.5, BR + 1.5);
    hull(){ ext_s(B_BACK + 0.69, B_BACK + 0.7) rrect2(BA + BCL + 1.5, BB + BCL + 1.5, BR + 1.5); ext_s(G0 - 0.01, G0) rrect2(BA + BCL, BB + BCL, BR); }
    ext_s(G0 - 0.01, B_FACE - 0.6) rrect2(BA, BB, BR);
    hull(){ ext_s(B_FACE - 0.61, B_FACE - 0.6) rrect2(BA, BB, BR); ext_s(B_FACE - 0.01, B_FACE) rrect2(BA - 0.6, BB - 0.6, BR - 0.6); }
}
module button_guide() intersection(){
    ext_s(G0, FX1 - 0.5) hull(){ peaked(BA + BCL + 3, BB + BCL + 3, BR + 3, false, true); translate(BC2 + (reach(BA + BCL, BB + BCL, 1) + 3)*VUP) circle(3); }
    halfspace_h(H_BOT - 0.5, false); translate([0, 0, -1]) linear_extrude(300) footprint(0.5);
}
module button_bore() union(){
    ext_s(G0 - 1, FX1 - W + 0.01) peaked(BA + BCL, BB + BCL, BR, true, false);
    ext_s(FX1 - W, FX1 + 1) rrect2(BA + 0.4, BB + 0.4, BR + 0.4);
    hull(){ ext_s(FX1 - 1.0, FX1 - 0.99) rrect2(BA + 0.4, BB + 0.4, BR + 0.4); ext_s(FX1 + 0.01, FX1 + 0.02) rrect2(BA + 1.4, BB + 1.4, BR + 1.4); }
}
module ejector() { lever(); bracket(); button(); }
if (MODE == "lever") lever();
if (MODE == "lever_pressed") lever(PRESS_ANG);
if (MODE == "bracket") bracket();
if (MODE == "button") button();
if (MODE == "button_pressed") button(B_TRAVEL);
if (MODE == "lever_print") linear_extrude(LV_T) lever2d();
module flat_t(t0) multmatrix([[1,0,0,0],[0,cos(TH),sin(TH),0],[0,-sin(TH),cos(TH),0],[0,0,0,1]]) translate(-C) children();
if (MODE == "cheeks_print") {
    translate([0, 0, 0]) multmatrix([[1,0,0,0],[0,0,1,0],[0,-1,0,TL - 3.3],[0,0,0,1]]) flat_t(0) cheek(-1);
    translate([0, 40, 0]) multmatrix([[1,0,0,0],[0,0,1,0],[0,1,0,-(TL + 3.3)],[0,0,0,1]]) flat_t(0) cheek(1);
}
if (MODE == "blocks_print") for (i = [0:2]) translate([i*14, 0, 0]) {
    difference(){ linear_extrude(6.6) det2d([0.08, 0, -0.08][i]); translate([0, 0, 6.2]) linear_extrude(1) translate(BOLT2 + [-1.2, 3.2]) text(["S", "M", "F"][i], size = 2.4, font = "Liberation Sans:style=Bold"); }
    translate([0, 0, 6.59]) linear_extrude(2.5) translate(PEG2) circle(d = 3.0, $fn = 24);
}
if (MODE == "button_print") translate([0, 0, -B_BACK]) multmatrix([[0,1,0,0],[0,0,1,0],[1,0,0,0],[0,0,0,1]]) multmatrix([[1,0,0,0],[0,cos(TH),sin(TH),0],[0,-sin(TH),cos(TH),0],[0,0,0,1]]) translate(-C) button();
KEY = 9; KEY_R = 2; KREV = 0.3; KFL = 0.9;
PAD_C = [-42 + DXM, -3.5]; PAD_P = 11;
ROCK = [PAD_C[0], -42, 11, 30, 3, 0, 3]; ROCK_SW = 10;
KEYS = [for (a = [[0, 1, 0], [0, -1, 180], [-1, 0, 90], [1, 0, -90]]) [PAD_C[0] + a[0]*PAD_P, PAD_C[1] + a[1]*PAD_P, KEY, KEY, KEY_R, a[2], 1]];
WH_R = 20; WH_W = 9; WH_PROUD = 2.5; WH_CL = 0.6;
WH_C = [PAD_C[0], -42, H_TOP + WH_PROUD - WH_R];
WH_S0 = WH_C[0] - WH_W/2;
EC_MOUNT = WH_S0 + 20;
EC_BODY = [6.5, 12.4]; EC_BUSH = [9.0, 7.0];
EC_NUT = [14.0, 2.0];
BR_T = 2.0;
function dir2(a) = [cos(a), sin(a)];
SW_PTS = [for (k = KEYS) [k[0], k[1]]];
K_LEN = H_TOP - H_BOT;
SW_PLUNGER = 5.0; SW_BODY = 3.5; SW_PRE = -0.4;
PL_TOP = H_BOT - 1.0 - SW_PLUNGER + SW_PRE;
PL_T = 2.0;
POSTS = [[-57 + DXM, 14], [-27 + DXM, 14], [-58.5 + DXM, -21], [-25.5 + DXM, -21]];
module kshape(k, g = 0) offset(r = k[4] + g) square([k[2] - 2*k[4], k[3] - 2*k[4]], center = true);
module arrowhead() offset(r = 0.4) polygon([[-2.0, -1.0], [2.0, -1.0], [0, 1.4]]);
module zicon() { translate([0, -0.6]) arrowhead(); translate([-2.4, 1.6]) offset(r = 0.35) square([4.8, 0.01]); }
module icon(k) rotate(k[5]) {
    if (k[6] == 1) arrowhead();
    if (k[6] == 2) zicon();
    if (k[6] == 3) { translate([0, ROCK_SW]) zicon(); translate([0, -ROCK_SW]) rotate(180) zicon(); translate([-2.5, 0]) offset(r = 0.3) square([5, 0.01]); }
}
module key_local(k, len) difference(){
    union(){
        linear_extrude(1.0) kshape(k, KFL);
        translate([0, 0, 0.99]) linear_extrude(len + 0.01) kshape(k);
    }
    if (k[6] > 0) translate([0, 0, 1.0 + len - 0.6]) linear_extrude(1) icon(k);
}
module keys(press = 0) { for (k = KEYS) deckf() translate([k[0], k[1], H_BOT - 1.0 - press]) key_local(k, K_LEN); }
module keys_deck_cuts() deckf() {
    for (k = KEYS) translate([k[0], k[1], H_BOT - 1]) linear_extrude(K_LEN + 2) kshape(k, KREV);
    translate([WH_S0 - WH_CL, WH_C[1], 0]) hull(){
        translate([0, -12 + 0.5, H_TOP + 0.5]) cube([WH_W + 2*WH_CL, 24 - 1, 0.01]);
        translate([0, -12 - (H_TOP - H_BOT) - 1, H_BOT - 1]) cube([WH_W + 2*WH_CL, 24 + 2*(H_TOP - H_BOT) + 2, 0.01]);
    }
    for (p = BR_EARS) translate([p[0], p[1], H_BOT]) mirror([0, 0, 1]) m4_pilot(6.5);
    translate([EC_MOUNT - BR_T - EC_NUT[1] - 1.5, WH_C[1], WH_C[2]]) rotate([0, 90, 0]) cylinder(d = EC_NUT[0] + 1.6, h = EC_NUT[1] + 1.5, $fn = 48);
}
module wheel_local() difference(){
    cylinder(r = WH_R, h = WH_W, $fn = 160);
    for (i = [0:71]) rotate(i*5) translate([WH_R - 0.5, -0.3, -1]) cube([1, 0.6, WH_W + 2]);
    translate([0, 0, -1]) cylinder(d = 6.0, h = WH_W + 2, $fn = 32);
    for (z = [-0.01, WH_W - 0.6]) translate([0, 0, z]) difference(){ cylinder(r = WH_R + 1, h = 0.61, $fn = 160); cylinder(r1 = z < 0 ? WH_R - 0.6 : WH_R, r2 = z < 0 ? WH_R : WH_R - 0.6, h = 0.61, $fn = 160); }
}
module wheel(ang = 0) deckf() translate([WH_S0, WH_C[1], WH_C[2]]) rotate([0, 90, 0]) rotate([0, 0, ang]) wheel_local();
module encoder() deckf() translate([0, WH_C[1], WH_C[2]]) rotate([0, 90, 0]) {
    translate([0, 0, WH_S0]) cylinder(d = 6, h = EC_MOUNT - WH_S0, $fn = 24);
    translate([0, 0, EC_MOUNT - EC_BUSH[1]]) cylinder(d = EC_BUSH[0], h = EC_BUSH[1], $fn = 32);
    translate([-EC_BODY[1]/2, -EC_BODY[1]/2, EC_MOUNT]) cube([EC_BODY[1], EC_BODY[1], EC_BODY[0]]);
    translate([-EC_BODY[1]/2 + 1, -EC_BODY[1]/2 + 1, EC_MOUNT + EC_BODY[0]]) cube([EC_BODY[1] - 2, EC_BODY[1] - 2, 3.5]);
    translate([0, 0, EC_MOUNT - BR_T - EC_NUT[1]]) cylinder(d = EC_NUT[0], h = EC_NUT[1], $fn = 6);
}
BR_EARS = [[EC_MOUNT + 5, WH_C[1] - 11.5], [EC_MOUNT + 5, WH_C[1] + 11.5]];
EC_CL = 0.3; CR_T = 1.6;
module enc_bracket() deckf() difference(){
    union(){
        translate([EC_MOUNT - BR_T, WH_C[1] - 14.5, WH_C[2] - EC_BODY[1]/2 - EC_CL - CR_T]) cube([BR_T, 29, H_BOT - (WH_C[2] - EC_BODY[1]/2 - EC_CL - CR_T)]);
        for (sg = [-1, 1]) translate([EC_MOUNT - BR_T, WH_C[1] + sg*11.5 - 3, H_BOT - 3]) cube([9.5, 6, 3]);
        for (sg = [-1, 1]) translate([EC_MOUNT - 0.01, WH_C[1] + sg*(EC_BODY[1]/2 + EC_CL + CR_T/2) - CR_T/2, WH_C[2] - EC_BODY[1]/2 - EC_CL - CR_T])
            cube([6.0, CR_T, H_BOT - 0.3 - (WH_C[2] - EC_BODY[1]/2 - EC_CL - CR_T)]);
        translate([EC_MOUNT - 0.01, WH_C[1] - EC_BODY[1]/2 - EC_CL - CR_T, WH_C[2] - EC_BODY[1]/2 - EC_CL - CR_T]) cube([6.0 + 7, EC_BODY[1] + 2*EC_CL + 2*CR_T, CR_T]);
    }
    translate([EC_MOUNT - BR_T - 1, WH_C[1], WH_C[2]]) rotate([0, 90, 0]) cylinder(d = EC_BUSH[0] + 0.6, h = BR_T + 2, $fn = 40);
    for (p = BR_EARS) translate([p[0], p[1], H_BOT - 5]) cylinder(d = 4.5, h = 6, $fn = 32);
    translate([EC_MOUNT + 6.0 + 3.5, WH_C[1], WH_C[2] - 10]) linear_extrude(5) square([1.6, 4], center = true);
}
module plate2d() offset(r = 5) offset(delta = -5) translate([-63 + DXM, -26]) square([42.7, 46]);
PK = 1.2; SW_PADX = 1.0;
module sw_pockets(pts, top, t, names = []) for (i = [0:len(pts) - 1]) translate([pts[i][0], pts[i][1], 0]) {
    translate([0, 0, top]) linear_extrude(PK + 1) difference(){
        square([6.3 + 2*SW_PADX, 6.3], center = true);
        for (sx = [-1, 1]) translate([sx*(3.15 + SW_PADX/2 + 0.005), 0]) square([SW_PADX + 0.01, 2.0], center = true);
        for (sx = [-1, 1]) translate([sx*3.15, 0]) circle(r = 0.4, $fn = 16);
    }
    for (sx = [-1, 1], sy = [-1, 1]) hull() for (dx = [0, SW_PADX]) translate([sx*(3.25 + dx), sy*2.25, top - t - 1]) cylinder(d = 1.3, h = t + 2, $fn = 16);
    if (len(names) > i) translate([0, 0, top - t - 0.01]) linear_extrude(0.41) mirror([1, 0, 0]) text(names[i], size = 2.6, font = "Liberation Sans:style=Bold", halign = "center", valign = "center");
    translate([-3.25 - 1.7, -2.25, top - t - 0.01]) cylinder(d = 1.1, h = 0.41, $fn = 16);
}
module tie_slots(pts, top, t) for (c = pts) translate([c[0], c[1], top - t - 1]) linear_extrude(t + PK + 2) square([1.6, 4], center = true);
module cb_post(top, base, t) { translate([0, 0, base - t - 1]) cylinder(d = 7.6, h = top - 1.5 - base + t + 1, $fn = 40); translate([0, 0, base - t - 1]) cylinder(d = 4.5, h = 40, $fn = 32); }
module switch_plate() deckf() difference(){
    union(){
        translate([0, 0, PL_TOP - PL_T]) linear_extrude(PL_T + PK) plate2d();
        for (p = POSTS) translate([p[0], p[1], PL_TOP - 0.01]) cylinder(d = 9.6, h = H_BOT - PL_TOP + 0.01);
    }
    sw_pockets(SW_PTS, PL_TOP, PL_T, ["U", "D", "L", "R"]);
    tie_slots([[-23.2 + DXM, -9], [-23.2 + DXM, 1]], PL_TOP, PL_T);
    translate([WH_S0 - 0.8, WH_C[1], WH_C[2]]) rotate([0, 90, 0]) cylinder(r = WH_R + 0.8, h = WH_W + 1.6, $fn = 160);
    for (p = POSTS) translate([p[0], p[1], 0]) cb_post(H_BOT, PL_TOP, PL_T);
}
module switches() { deckf() for (k = SW_PTS) translate([k[0], k[1], PL_TOP]) sw_model(); sidef() for (k = SKEYS) translate([k[0], k[1], SPL_TOP]) mirror([0, 0, 1]) sw_model(); }
module sw_model() { translate([-3, -3, 0]) cube([6, 6, SW_BODY]); translate([0, 0, SW_BODY - 0.01]) cylinder(d = 3.5, h = SW_PLUNGER - SW_BODY + 0.01, $fn = 24); }
module keys_deck_pilots() deckf() for (p = POSTS) translate([p[0], p[1], H_BOT]) mirror([0, 0, 1]) m4_pilot(6.5);
module sidef() deckf() multmatrix([[0,0,1,FX0],[1,0,0,0],[0,-1,0,0],[0,0,0,1]]) children();
S_PAD = 5.0;
SKEYS = [for (i = [0:3]) [TL - 19.5 + 13*i, 24, 10, 6, 1.5, 0, 0]];
SPL_TOP = S_PAD + 1.0 + SW_PLUNGER - SW_PRE;
S_POSTS = [[TL - 33, 24], [TL + 33, 24]];
function down2() = [-sin(TH), cos(TH)];
module side_keys(press = 0) sidef() for (k = SKEYS) translate([k[0], k[1], S_PAD + 1.0 + press]) mirror([0, 0, 1]) key_local(k, S_PAD);
UP2 = [sin(TH), -cos(TH)];
function reach2(a, b) = max([for (sa = [-1, 1], sb = [-1, 1]) let(c = [sa*a, sb*b]) c*UP2 + abs(c[0]*UP2[1] - c[1]*UP2[0])]);
module side_cuts() sidef() for (k = SKEYS) translate([k[0], k[1], 0]) {
    translate([0, 0, -1]) linear_extrude(W + 1.01) kshape(k, KREV);
    translate([0, 0, W]) linear_extrude(S_PAD - W + 0.01) hull(){ kshape(k, KREV); translate(UP2*reach2(k[2]/2 + KREV, k[3]/2 + KREV)) circle(0.05); }
}
module side_pad() sidef() hull(){
    translate([0, 0, W - 0.01]) linear_extrude(S_PAD - W + 0.01) offset(r = 3) offset(delta = -3) translate([TL - 39, 24 - 9]) square([78, 18]);
    translate([0, 0, W - 0.01]) linear_extrude(0.01) translate(down2()*(S_PAD - W)) offset(r = 3) offset(delta = -3) translate([TL - 39, 24 - 9]) square([78, 18]);
}
module side_bosses() sidef() for (p = S_POSTS) hull(){
    translate([p[0], p[1], W - 0.01]) cylinder(d = 11, h = 7 - W + 0.01);
    translate([p[0], p[1], W - 0.01]) linear_extrude(0.01) translate(down2()*(7 - W)) circle(d = 11);
}
module side_pilots() sidef() for (p = S_POSTS) translate([p[0], p[1], 7]) m4_pilot(6);
module side_plate() sidef() translate([0, 0, SPL_TOP]) mirror([0, 0, 1]) difference(){
    union(){
        translate([0, 0, -PL_T]) linear_extrude(PL_T + PK) offset(r = 4) offset(delta = -4) translate([TL - 39, 24 - 9]) square([78, 18]);
        for (p = S_POSTS) translate([p[0], p[1], -0.01]) cylinder(d = 11, h = SPL_TOP - 7 + 0.01);
    }
    sw_pockets([for (k = SKEYS) [k[0], k[1]]], 0, PL_T, ["1", "2", "3", "4"]);
    tie_slots([[TL + 31.5, 19.5], [TL + 31.5, 28.5]], 0, PL_T);
    for (p = S_POSTS) translate([p[0], p[1], 0]) cb_post(SPL_TOP - 7, 0, PL_T);
}
if (MODE == "keys") { keys(); side_keys(); wheel(); }
if (MODE == "keys_pressed") { keys(0.25); side_keys(0.25); }
if (MODE == "switch_plate") { switch_plate(); side_plate(); }
if (MODE == "switches") switches();
if (MODE == "panel_keys") keys();
if (MODE == "wheel") wheel();
if (MODE == "encoder") encoder();
if (MODE == "enc_bracket") enc_bracket();
if (MODE == "wheel_print") wheel_local();
if (MODE == "enc_bracket_print") multmatrix([[0,1,0,0],[0,0,1,0],[1,0,0,-(EC_MOUNT - BR_T)],[0,0,0,1]]) multmatrix([[1,0,0,0],[0,cos(TH),sin(TH),0],[0,-sin(TH),cos(TH),0],[0,0,0,1]]) translate(-C) enc_bracket();
if (MODE == "side_keys") side_keys();
if (MODE == "deck_plate") switch_plate();
if (MODE == "side_plate") side_plate();
if (MODE == "keys_print") { for (i = [0:3]) translate([(i % 2)*14, floor(i/2)*14, 0]) key_local(KEYS[i], K_LEN);
                             for (i = [0:3]) translate([46 + (i % 2)*15, floor(i/2)*11, 0]) key_local(SKEYS[i], S_PAD); }
if (MODE == "switch_plate_print") translate([0, 0, -(PL_TOP - PL_T)]) multmatrix([[1,0,0,0],[0,cos(TH),sin(TH),0],[0,-sin(TH),cos(TH),0],[0,0,0,1]]) translate(-C) switch_plate();
if (MODE == "side_plate_print") translate([0, 0, PL_T]) multmatrix([[1,0,0,0],[0,1,0,0],[0,0,1,0],[0,0,0,1]]) side_plate_local();
module side_plate_local() difference(){ union(){ translate([0, 0, -PL_T]) linear_extrude(PL_T + PK) offset(r = 4) offset(delta = -4) translate([TL - 39, 24 - 9]) square([78, 18]); for (p = S_POSTS) translate([p[0], p[1], -0.01]) cylinder(d = 11, h = SPL_TOP - 7 + 0.01); } sw_pockets([for (k = SKEYS) [k[0], k[1]]], 0, PL_T, ["1", "2", "3", "4"]); tie_slots([[TL + 31.5, 19.5], [TL + 31.5, 28.5]], 0, PL_T); for (p = S_POSTS) translate([p[0], p[1], 0]) cb_post(SPL_TOP - 7, 0, PL_T); }
function col_top(g) = g - COL_GAP;
module collar_local(g) difference(){
    translate([0, 0, COL_SEAT]) cylinder(d = COL_D, h = col_top(g) - COL_SEAT, $fn = 96);
    translate([0, 0, COL_SEAT - 0.01]) cylinder(d1 = 5 + CONE_M + 2*(g - COL_SEAT + 0.01), d2 = 5 + CONE_M + 2*(g - col_top(g) - 0.01), h = col_top(g) - COL_SEAT + 0.02, $fn = 96);
    translate([0, -(5 + CONE_M + 2*(g - COL_SEAT))/4 - 3.2, COL_SEAT - 0.01]) linear_extrude(0.41) mirror([1, 0, 0])
        text(str(g > 0 ? "+" : "", g), size = 2.2, font = "Liberation Sans:style=Bold", halign = "center", valign = "center");
}
module collar(g = COL_NOM) deckf() collar_local(g);
if (MODE == "collar") collar();
if (MODE == "collars_print") for (i = [0:len(COL_G) - 1]) translate([(i % 3)*24, floor(i/3)*24, 0]) mirror([0, 0, 1]) translate([0, 0, -col_top(COL_G[i])]) collar_local(COL_G[i]);
NECK_FACE = YB - 0.8;
module neck_end2d() union() for (k = [0:9]) projection(cut = true) rotate([-90, 0, 0]) translate([0, -(NECK_FACE + 0.01 + k*0.0865), 0]) import("../bolted_joint/base/chassis.stl");
module neck_pocket() translate([0, YB + 0.01, 0]) rotate([90, 0, 0]) linear_extrude(1.01) offset(r = 0.2, $fn = 32) neck_end2d();
module neck_top2d() intersection(){ projection(cut = true) translate([0, 0, -43.9]) import("../bolted_joint/base/chassis.stl"); translate([-200, YB - 0.01]) square([400, 4.5]); }
module neck_fillet() intersection(){ translate([0, 0, 44.2]) linear_extrude(4.01) neck_top2d();
    rotate([90, 0, 90]) linear_extrude(400, center = true) difference(){ translate([YB - 0.01, 44.2]) square([4.01, 4]); translate([YB + 4, 48.2]) circle(r = 4, $fn = 64); } }
