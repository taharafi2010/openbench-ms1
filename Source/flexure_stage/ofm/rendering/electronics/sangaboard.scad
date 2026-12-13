// NB this file has been edited from the auto-generated version
// to wrap it in a module, for ease of reuse

module sangaboard_v0_5_kicad_export() {
    color("#D2D1C7") import("./sangaboard_colors/sangaboard_D2D1C7.stl");
    color("#614537") import("./sangaboard_colors/sangaboard_614537.stl");
    color("#262525") import("./sangaboard_colors/sangaboard_262525.stl");
    color("#B0A998") import("./sangaboard_colors/sangaboard_B0A998.stl");
    color("#E4E3CF") import("./sangaboard_colors/sangaboard_E4E3CF.stl");
    color("#151618") import("./sangaboard_colors/sangaboard_151618.stl");
    color("#464646") import("./sangaboard_colors/sangaboard_464646.stl");
    color("#DBBC7E") import("./sangaboard_colors/sangaboard_DBBC7E.stl");
    color("#292929") import("./sangaboard_colors/sangaboard_292929.stl");
    color("#5F5F5F") import("./sangaboard_colors/sangaboard_5F5F5F.stl");
    color("#B66D2E") import("./sangaboard_colors/sangaboard_B66D2E.stl");
    color("#000000") import("./sangaboard_colors/sangaboard_000000.stl");
    color("#BF9C3B") import("./sangaboard_colors/sangaboard_BF9C3B.stl");
    color("#808080") import("./sangaboard_colors/sangaboard_808080.stl");
    color("#200235D4") import("./sangaboard_colors/sangaboard_200235D4.stl");
    color("#F5F5F5") import("./sangaboard_colors/sangaboard_F5F5F5.stl");
}

module sangaboard_v0_5() {
    translate([26.5, 33.8, 1.6]) {
        rotate(90) {
            scale(2.54) {
                sangaboard_v0_5_kicad_export();
            }
        }
    }
    sanga_mount_spacing_block();
    sanga_40_pin_solder();
}

function sangaboard_v0_5_dims() = [65, 57, 1.6];

// The kicad import has an 8.5mm connector height
// This module adds a simple block to increase the height to 11mm
module sanga_mount_spacing_block(){
    pitch = 0.1 * 25.4;
    translate([7.2, 49.9, -11]){
        color("#262525"){
            cube([20*pitch, 2*pitch, 10],center=false);
        }
    }
}


// The Kicad import has no solder on through-hole components
// This module adds solder to the visible pins of the 40-pin Pi connector
module sanga_40_pin_solder(){
    pitch = 0.1 * 25.4;
    first_pin = [7.2+pitch/2, 49.9+pitch/2, sangaboard_v0_5_dims().z];
    for (i = [0:19]){
        for (j = [0:1]){
            translate(first_pin + [i*pitch, j*pitch, 0]){
                color("#a9a8a8"){
                    cylinder(d1=pitch/2, d2=0.1, h=1, center=false, $fn=12);
                }
            }
        }
    }
}
