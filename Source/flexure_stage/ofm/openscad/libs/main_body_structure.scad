
use <./utilities.scad>
use <./string_utils.scad>
use <./compact_nut_seat.scad>
use <./logo.scad>
use <./z_axis.scad>
use <./wall.scad>
use <./main_body_transforms.scad>
use <../reflection_illuminator.scad>
use <./libdict.scad>
use <./microscope_parameters.scad> //All the geometric variables are now in here.
use <./lib_microscope_stand.scad>
use <./cameras/logitech_c270.scad>

$fn = 32;

// base_mounting_holes returns a list of the holes for mounting the microscope
// to the base. By default it returns all four holes.
// To get only the back hole run `base_mounting_holes("back")`
// To get only the front holes run `base_mounting_holes("front")`
function base_mounting_holes(params, type="all") = let
(
    back_lug_hole_x = back_lug_x_pos(params) + microscope_wall_t()/2 - lug_back_offset().x,
    back_pos = [[back_lug_hole_x,-8,0],
               [-back_lug_hole_x,-8,0]],
    actuator_offset = [-1, -1, 0] * actuator_housing_xy_size().x/2/sqrt(2),
    y_front_lug_pos = y_actuator_pos(params) + actuator_offset + [-6.5, .5, 0],
    front_pos =[y_front_lug_pos,
               [-y_front_lug_pos.x, y_front_lug_pos.y, 0]],
    back = (type == "back") || (type == "all"),
    front = (type == "front") || (type == "all"),
    //Set which holse to output
    holes = [back?back_pos:[], front?front_pos:[]]
    //Final list comprehension make a single list of holes
) [for (h = holes) each h];

module leg_flexures(params, brace){
    // These are the flexures on the top and bottom of the leg that connect the
    // two vertical bars together.
    //
    // `brace` sets the distance to widen the block at the bottom of the leg
    //  two flexures are produced offset by brace. Therefore
    //  * if brace=0 there is one normal sized flexure.
    //  * if brace=flex_dims().x there is one double width fexure
    //  * if brace>flex_dims().x there are two separate flexures
    leg_block_t = key_lookup("leg_block_t", params);
    block_size = [leg_middle_w(), leg_dims(params).y, leg_block_t];
    flex_size = [leg_outer_w(params), leg_dims(params).y, flex_dims().z];

    for (i = [0,1]){
        z_pos=[lower_xy_flex_z(), upper_xy_flex_z(params)][i];
        brace_pos= [brace, 0][i];
        translate_z(z_pos){
            //Hull two blocks to make a big one
            hull(){
                repeat([0,brace_pos,0],2){
                    translate_x(-block_size.x/2){
                        cube(block_size);
                    }
                }
            }
            //Repeat two flexures may be separate depending on brace.
            repeat([0,brace_pos,0],2){
                translate_x(-flex_size.x/2){
                    cube(flex_size);
                }
            }
        }
    }

}

module leg(params, brace=flex_dims().x){
    // The legs support the stage - this is either used directly
    // or via "actuator" to make the legs with levers

    fw=flex_dims().x;

    union(){
           //leg
        reflect_x(){
            //vertical bars of the leg
            translate_x(leg_middle_w()/2+flex_dims().y){
                hull(){
                    cube(leg_dims(params));
                    //extend the base to make the bars triangular
                    cube([leg_dims(params).x, fw+brace ,tiny()]);
                }
            }
        }
        leg_flexures(params, brace);
    }
}

module leg_ladder_ties(params){
    //thin links between legs
    flex_sep = upper_xy_flex_z(params)-lower_xy_flex_z();
    n = floor(flex_sep/leg_link_spacing());
    leg_inner_w = leg_outer_w(params) - 2 * leg_dims(params).x;
    if(n > 2){
        // adjust spacing so it is even
        link_space_adj = flex_sep/n;
        translate([0, leg_dims(params).y/2, lower_xy_flex_z()+link_space_adj]){
            repeat([0, 0, link_space_adj], n-1){
                cube([leg_inner_w + tiny(), 2, 0.5],center=true);
            }
        }
    }
}

module all_leg_ladder_ties(params, ties_only=false){
    // thin links between all four legs
    ties = key_lookup("print_ties", params);
    manual = ! (key_lookup("include_motor_lugs", params));

    flex_sep = upper_xy_flex_z(params)-lower_xy_flex_z();
    n = floor(flex_sep/leg_link_spacing());
    h = (n-2.5) * flex_sep/n;

    if (! ties_only){
        difference(){
            each_leg(params){
                leg_ladder_ties(params);
            }
            if (!ties && manual){
                translate([-999/2, -999, h]){
                    cube([999,999,999], center=false);
                }
            }
            if (manual){
                difference(){
                    c270_main_body_leg_cutout(params);
                    translate_x(-999/2){
                        cube([999,999,999], center=false);
                    }
                }
            }
        }
    }
    else if (manual){
        difference(){
            intersection(){
                each_rear_leg(params){
                    leg_ladder_ties(params);
                }
                translate_z(h + 999/2){
                    cube([999,999,999], center=true);
                }
            }
            // Cut out the camer space, slightly widened so that the ends of the 
            // ties are below the surface of the leg.
            scale([1.01,1,1]){
                c270_main_body_leg_cutout(params);
            }
        }
    }
}

/* A chamfer to be cut from the actuator legs using difference()

This is used on the legs near the actuators to allow full range of 
motion against the z-axis.

:param params: microscope parameters
*/
module actuator_leg_chamfer(params){
    r = 5;
    cylinder_centre_x = leg_middle_w()/2 + flex_dims().y + leg_dims(params).x + r - 0.5; //0.5mm offset just touches at 7.1 deg
    cylinder_centre_z = 15;
    translate_x(cylinder_centre_x){
        hull(){
            translate_z(cylinder_centre_z){
                rotate([90,0,-25]){
                    cylinder(r=r, h=99, center=true, $fn=32);
                }
            }
            translate_z(upper_xy_flex_z(params)-cylinder_centre_z){
                rotate([90,0,-25]){
                    cylinder(r=r, h=99, center=true, $fn=32);
                }
            }
        }
    }
}

module actuator_leg(params){
    // The wide leg that supports the stage on the actuator side,
    // plus the horizontal lever that meets the flexure at the bottom
    // of the actuator column. This does not include the flexure itself.

    // MS1 fork: OpenFlexure's brace is a fixed 20. MS1's low stage shortens the lever
    // (actuating_nut_r 23.4 vs 34.3), which brings the screw seat 11 mm closer, and a 20 brace
    // then runs into the housing wall and fuses the moving leg to the fixed body. Cap it to leave
    // a flexure-width (1.5) gap to the housing. OpenFlexure's own parameters still give 20.
    fw=flex_dims().x;
    brace=min(20, actuating_nut_r(params) - actuator_housing_xy_size().y/2 - fw - flex_dims().y);
    w = actuator_dims(params).x;

    union(){
        difference(){
            leg(params, brace=brace);
            // cut a chamfer to allow full range of motion against the z-axis
            reflect_x(){
                actuator_leg_chamfer(params);
            }
        }

        //arm (horizontal bit)
        difference(){
            sequential_hull(){
                translate_x(-leg_middle_w()/2){
                    cube([leg_middle_w(),brace+fw,4]);
                }
                translate_x(-w/2){
                    cube([w,brace+fw+0,actuator_dims(params).z]);
                }
                translate_x(-w/2){
                    cube(actuator_dims(params));
                }
            }
            //don't foul the actuator column
            translate_y(actuating_nut_r(params)){
                actuator_end_cutout();
            }
        }

    }
}

module actuator_silhouette(params, h=999){
    // This defines the cut-out from the base structure for the XY
    // actuators.
    linear_extrude(2*h,center=true){
        minkowski(){
            circle(r=flex_dims().y,$fn=12);
            projection(){
                actuator_leg(params);
            }
        }
    }
}

module mounting_hole_lugs(params, holes=true){
    // lugs either side of the XY table to bolt the microscope down
    // these are to mount onto the baseplate

    //Just get one lug hole and then reflect the lug.
    hole_pos = base_mounting_holes(params);
    for (n = [0:len(hole_pos)-1]){
        hole = hole_pos[n];
        angle = lug_angles(params)[n];
        m3_lug(hole, angle, holes=holes);
    }
}

module m3_lug(pos, angle, holes=true){
    // position in the hole position. Rotate about hole

    translate(pos){
        rotate(angle){
            difference(){
                //the lug
                hull(){
                    translate(lug_back_offset()){
                        cube([10,tiny(),10]);
                    }
                    // MS1 fork: rounded-square M4 lug pad (OpenFlexure: round d 8.8, M3)
                    linear_extrude(3) offset(r=2) square(8, center=true);
                }
                //the lug hole
                if (holes) {
                    translate_z(3){
                        generic_counterbore(bore_d=8.5, bore_h=10, hole_d=4.5, hole_h=10, $fn=24);
                    }
                }
            }
        }
    }
}

// Module: reflection_illuminator_cutout()
// Usage:
//    difference(){
//        an_object();
//        reflection_illuminator_cutout(extra_depth=0);
//    }
// Arguments:
//   extra_depth = a distance for making the cut-out deeper than the standard 22mm below the z=0 datum
// Description:
//   The shape for a hole in the main body for the reflection illuminator to poke through.
module reflection_illuminator_cutout(extra_depth=0){
    top_cutout_w = 17.8;
    mid_cutout_w = illuminator_width() + 1;
    bottom_cutout_w = illuminator_width() + 4;
    cutout_below_zero = 22; // size of cut-out below the z = 0 datum

    // Create a trapezoidal shape with width=top_cutout_w at the top.
    // This is the widest cutout we can make at height 'reflection_cutout_height()'
    // without the bridge having a corner in it.
    // Use to extrude and then rotate about the x-axis
    reflecton_illuminator_cutout_points = [[-(bottom_cutout_w)/2, -cutout_below_zero-extra_depth],
                                        [-(bottom_cutout_w)/2, 0.5],
                                        [-(mid_cutout_w)/2, 11],
                                        [-top_cutout_w/2, reflection_cutout_height()],
                                        [top_cutout_w/2, reflection_cutout_height()],
                                        [(mid_cutout_w)/2, 11],
                                        [(bottom_cutout_w)/2, 0.5],
                                        [(bottom_cutout_w)/2, -cutout_below_zero-extra_depth]
                                        ];

    // gap between illuminator cut-out and break-out block
    gap = 1.5;

    difference(){
        rotate_x(90){
            linear_extrude(height=999, center=false, twist=0){
                polygon(reflecton_illuminator_cutout_points);
            }
        }
        union(){
            // Distance to wall is set as a fixed number here:
            // knock_out_displace_y makes the break-out part thinner than the main wall
            // mainly to make the webs easier to cut. 
            knock_out_displace_y = 26 ;
            knock_out_web_thickness = 0.6;
            translate_y(-knock_out_displace_y){
                rotate_x(90){
                    linear_extrude(height=50, center=false, twist=0){
                        offset(-gap){
                            polygon(reflecton_illuminator_cutout_points);
                        }
                    }
                }
            }
            // Lower supporting web in the microscope body. The base overlaps the body by 3mm 
            // which is set in lib_microscope_stand.scad as microscope_depth()
            // so this is set to be at exactly the top of the base. 
            translate([-40/2, (-50 - knock_out_displace_y), microscope_depth() - knock_out_web_thickness]){
                cube([40, 50, knock_out_web_thickness]);
            }
            // Supporting web towards the top of the cutout in the microscope body.
            translate([-40/2, (-50 - knock_out_displace_y), reflection_cutout_height() - 3]){
                cube([40, 50, knock_out_web_thickness]);
            }
            // Supporting web in the base, just below z-zero datum
            translate([-40/2, (-50 - knock_out_displace_y), -2]){
                cube([40, 50, knock_out_web_thickness]);
            }
            // Supporting web at the bottom of the knock-out block, also serves as bridge during printing
            translate([-40/2, (-50 - knock_out_displace_y), -(cutout_below_zero + extra_depth - gap)]){
                cube([40, 50, knock_out_web_thickness]);
            }
        }
    }
}

module xy_stage(params, h=10, on_buildplate=false){
    // MS1 fork: the stage keeps OpenFlexure's four flat faces where the top leg flexures attach,
    // its thickness and its bridged underside, but its outline and aperture are MS1's own:
    // four lobes with concave scallops between them (OpenFlexure: straight chamfers), and a
    // rounded-square aperture (OpenFlexure: round). Mechanics are unchanged.
    side_length = leg_middle_w()+2*flex_dims().y;
    cut_out_side_length = leg_middle_w()-2*flex_dims().x;
    thickness = on_buildplate?h:h-1;
    z = on_buildplate?0:1;
    ap = ms1_stage_aperture();          // across the flats
    ap_r = ms1_stage_aperture_r();      // corner radius

    difference(){
        hull(){
            each_leg(params){
                translate([0,-flex_dims().y-tiny(),z+thickness/2]){
                    cube([side_length,2*tiny(),thickness],center=true);
                }
            }
        }
        // scallops between the leg faces (on the X and Y axes)
        for (a = [0, 90, 180, 270]) rotate(a)
            translate([ms1_scallop_c(), 0, -1]) cylinder(r=ms1_scallop_r(), h=99, $fn=96);
        // aperture: a sharp square for the first two bridged layers, then rounded corners above
        intersection(){
            union(){
                translate_z(z - tiny()) linear_extrude(0.4 + tiny()) square(ap, center=true);
                translate_z(z + 0.4) linear_extrude(99) offset(r=ap_r) square(ap - 2*ap_r, center=true);
            }
            //The hole is intersected with this cube so the area above the
            //top x-y flexures is not cut out
            hull(){
                each_leg(params){
                    cube([cut_out_side_length,tiny(),999],center=true);
                }
            }
        }
    }
}
function ms1_stage_aperture() = 37;      // inscribed r 18.5: the objective barrel (r 11) reaches the stage
                                         // underside at focus +2.05, and a stage corner moves 6.08 -> 1.4 clearance
function ms1_stage_aperture_r() = 7;
function ms1_scallop_r() = 14;
function ms1_scallop_c() = 23 + ms1_scallop_r();     // deepest point of each scallop at r 23 (4.5 mm ring)

module xy_actuator_column(params){
    ties = key_lookup("print_ties", params);
    actuator_h = key_lookup("actuator_h", params);
    nub = xy_actuator_top_nub(params);
    // MS1 fork: no print ties on the X/Y columns (they sit in a thin slit and were too hard to
    // break). MS1's column is short (actuator_h 25) and prints fine on its own. Z keeps its ties.
    actuator_column(actuator_h, join_to_casing=false, nub=nub);
}

module xy_actuators(params, ties_only=false){
    // Just the actuators for the xy.
    // If ties_only=true then only the ties to the casing are printed. This is useful for
    // rendering instructions

    each_actuator(params){
        //actuator is the leg bat to connect to the flexure at the bottom of the column
        if (! ties_only){
            actuator_leg(params);
        }
        translate_y(actuating_nut_r(params)){
            if (! ties_only){
                xy_actuator_column(params);
            }
            else{
                actuator_ties();
            }
        }
    }
}

module xy_screw_seat(params, label=""){

    h = key_lookup("actuator_h", params);
    include_motor_lugs = key_lookup("include_motor_lugs", params);
    screw_seat(params,
               h,
               travel=xy_actuator_travel(params),
               extra_z_space = xy_actuator_extra_space(params),
               include_motor_lugs=include_motor_lugs,
               extra_entry_h=actuator_dims(params).z+2,
               label=label);
}

function c270_cutout_params(params) = let(
    leg_width = leg_outer_w(params),
    leg_r = key_lookup("leg_r", params),
    leg_a = atan((leg_width/2) / leg_r), // angle subtended by the leg
    leg_side_r = sqrt(leg_r^2 + (leg_width/2)^2),
    leg_sep = 2 * leg_side_r * sin(45-leg_a),

    nominal_travel = upper_xy_flex_z(params) * flex_a(),
    clearance = 0.5,
    c270_lens_spacer_body_width = c270_dims().x + 1.5,
    c270_oversize = c270_lens_spacer_body_width + (nominal_travel + clearance)*2,
    cut_depth = (c270_oversize - leg_sep)/2,
    // The strengthening part should move by the leg thickness, in the x-direction
    cut_xy = leg_dims(params).x * sin(45),
    c270_z_space = 22,
    c270_mid_z = (upper_xy_flex_z(params) - 1) - (c270_z_space + 4)/2,
    dict = [
            ["leg_sep", leg_sep],
            ["c270_oversize", c270_oversize],
            ["cut_depth", cut_depth],
            ["cut_xy", cut_xy],
            ["c270_z_space", c270_z_space], // vertical height allowed for c270
            ["c270_mid_z", c270_mid_z],
            ["rounding", 2] // c270 cover rounding radius
            ]
) dict;

module c270_main_body_leg_cutout(params){
    leg_sep = key_lookup("leg_sep", c270_cutout_params(params));
    cut_round = key_lookup("rounding", c270_cutout_params(params));
    c270_oversize = key_lookup("c270_oversize", c270_cutout_params(params));
    c270_z_space = key_lookup("c270_z_space", c270_cutout_params(params));
    cut_depth= key_lookup("cut_depth", c270_cutout_params(params));
    c270_mid_z = key_lookup("c270_mid_z", c270_cutout_params(params));
    translate_z(c270_mid_z){
        rounded_cube([c270_oversize, 99, c270_z_space], cut_round, center=true);
        reflect_x(){
            translate([-(leg_sep/2 + (cut_depth - cut_round)), 0, c270_z_space/2 - cut_round]){
                rotate_x(90){
                    tangent_to_cylinder_plus(r=cut_round, angle=30, box=10);
                }
            }
        }
    }
}

module c270_main_body_leg_bulge(params){
    leg_r = key_lookup("leg_r", params);
    leg_width = leg_outer_w(params);
    // leg_sep = key_lookup("leg_sep", c270_cutout_params(params));
    cut_round = key_lookup("rounding", c270_cutout_params(params));
    c270_oversize = key_lookup("c270_oversize", c270_cutout_params(params));
    c270_z_space = key_lookup("c270_z_space", c270_cutout_params(params));
    // cut_depth= key_lookup("cut_depth", c270_cutout_params(params));
    cut_xy = key_lookup("cut_xy", c270_cutout_params(params));
    c270_mid_z = key_lookup("c270_mid_z", c270_cutout_params(params));
    translate([-cut_xy,cut_xy,0]){
        intersection(){
            leg_frame(params, 135){
                hull(){
                    intersection(){
                        leg(params);
                        // Hull the leg, so that there is a solid centre to use,
                        // but the top and bottom flexure blocks cause a problem
                        // so intersect above the lower block and below the top block
                        leg_block_avoid = key_lookup("leg_block_t", params) + 2;
                        translate([-leg_width, -2*leg_r, leg_block_avoid]){
                            cube([2*leg_width, 4*leg_r, upper_xy_flex_z(params)-leg_block_avoid], center=false);
                        }
                    }
                }
            }
            hull(){
                translate_z(c270_mid_z){
                    rounding = max(cut_round,5);
                    rounded_cube([c270_oversize, 4*leg_r, c270_z_space+4], rounding, center=true);
                    // A central object low down, to make sure that the part has a
                    // printable slope
                    translate_z(-c270_z_space){
                        rotate_x(90){
                            cylinder(d=10, h=4*leg_r, center=true);
                        }
                    }
                }
            }
        }
    }
}

module xy_legs_and_actuators(params){
    // This is the xy_actuators including the casing and all 4 legs

    manual = !(key_lookup("include_motor_lugs", params));

    // back legs - furthest from actuators
    difference(){
        reflect_x(){
            leg_frame(params, 135){
                leg(params);
            }
            if (manual){
                // bulge the legs to strengthen when cut for the c270 camera
                c270_main_body_leg_bulge(default_params());
            }
        }
        if (manual){
            // make space for the c270 camera
            c270_main_body_leg_cutout(default_params());
        }
    }
    //actuator columns and front legs - next to actuators
    xy_actuators(params);

    for(i = [0,1]){
        label = ["X","Y"][i];
        angle = [-45,45][i];
        leg_frame(params, angle){
            translate_y(actuating_nut_r(params)){
                xy_screw_seat(params, label);
            }
        }
    }
}

module internal_xy_structure(params){

    difference() {
        add_hull_base(microscope_base_t()){
            wall_inside_xy_stage(params);
        }
        central_optics_cut_out(params);
        // MS1 fork: no reflection-illuminator opening or knock-out panel. MS1 lights the slide from
        // above, so the back inner wall stays solid (stiffer, light-tight).
    }
}

module xy_stage_with_nut_traps(params)
{
    //This is the microscope xy-stage built at the correct height
    //and including the nut traps.
    stage_t = key_lookup("stage_t", params);
    difference(){
        translate_z(upper_xy_flex_z(params)){
            xy_stage(params, h=stage_t);
        }
        each_leg(params){
            // MS1 fork: plain holes for the platen's locating pegs (OpenFlexure: M3 nut traps)
            translate([0, -stage_hole_inset(), leg_height(params) - 2]){
                cylinder(d=3.45, h=99, $fn=24);
            }
            // MS1 fork: short lead-in (the slide clip screws only reach 3.5 into the stage)
            translate([0, -stage_hole_inset(), upper_xy_flex_z(params) + stage_t]){
                m4_lead_in(straight=0.2, taper=0.6);
            }
        }
    }
}

module xy_flexures(params){

    //Bottom flexures: flexures between legs and inner walls
    w=flex_dims().x;
    //The flexure length, increased for some overlap
    flex_len = flex_dims().y + microscope_wall_t()/2;
    each_leg(params){
        reflect_x(){
            translate([leg_middle_w()/2-w, 0, lower_xy_flex_z()+0.5]){
                //Each flexure is the hull of two offset cuboids.
                hull(){
                    repeat([flex_len,-flex_len,0],2){
                        cube([w, tiny(), flex_dims().z]);
                    }
                }
            }
        }
    }

    // Top flexures: flexures between legs and stage
    // NOTE: these connect the legs together, and pass all the way under the stage.
    // This is important! If they get cut then the bridges will fail!
    difference(){
        //Make a truncated square with a truncated "corner" at each leg
        hull(){
            each_leg(params){
                translate_z(upper_xy_flex_z(params)+flex_dims().z/2+0.5){
                    cube([leg_middle_w(),tiny(),flex_dims().z],center=true);
                }
            }
        }
        //chop out a smaller truncated square
        hull(){
            each_leg(params){
                cube([leg_middle_w()-2*flex_dims().x,tiny(),999],center=true);
            }
        }
    }
}

module xy_leg_ties(params){
    // Small ties that connect the legs to the walls of the structure to stop the
    // legs moving during printing. These muse be cut after printing.

    z_tr = actuator_wall_h()*0.7;
    // Note that the walls slope in by 6 degrees so must compensate tie length
    tie_length = flex_dims().y + z_tr*tan(6) + 2;
    x_tr = leg_middle_w()/2+flex_dims().y+flex_dims().x/2;
    y_tr = 1-tie_length;

    reflect_x(){
        leg_frame(params, 135){
            reflect_x(){
                translate([x_tr, y_tr, z_tr]){
                    cube([1, tie_length, 0.5]);
                }
            }
        }
    }
}

module xy_positioning_system(params){
    // This module creates the main XY positioning mechanism. Including the actuator columns.
    ties = key_lookup("print_ties", params);
    xy_legs_and_actuators(params);
    all_leg_ladder_ties(params);
    internal_xy_structure(params);
    xy_stage_with_nut_traps(params);

    // Connect the legs to the stage and structure with flexures
    xy_flexures(params);


    //tie the legs to the wall to stop movement during printing
    if (ties){
        xy_leg_ties(params);
    }
}

module inner_wall_hash(params, hash){
    // Using parameters that define the inner wall 
    // from inner_wall_vertex() and wall_inside_xy_stage()
    y_disp = 0.5-microscope_wall_t()-flex_dims().y;
    z_disp = inner_wall_h(params)/2;
    leg_frame(params, 45){
        rotate_x(6){
            translate([0,y_disp,z_disp]){
                rotate_x(90){
                    linear_extrude(20){
                        text(hash, size=3.8, halign="center", valign="center");
                    }
                }
            }
        }
    }
}

module central_optics_cut_out(params, h=10, center=true) {
    // Central cut-out for optics of main body
    linear_extrude(h, center=center){
        central_optics_cut_out_projection(params);
    }
}

module xy_actuator_cut_outs(params){
    each_actuator(params){
        actuator_silhouette(params, xy_actuator_travel(params)+actuator_dims(params).z);
        translate_y(actuating_nut_r(params)){
            screw_seat_outline(h=999,adjustment=-tiny(),center=true);
        }
    }
}

/* A shape with rounded top

The corner rounding is not quite circular, hulled into a cube before the top centre
of the circle to make a slightly more printable shape when it is cut out.

Used only for cutouts in actuator columns to view and test the actuators.

:param r: radius of the corner rounding
:param h: overall height of the shape (in z)
:param w: overall width of the shape (in x)
:param depth: overall depth of eth shape (in y)
*/
module rounded_cutout_shape(r=2, h=10, w=18, depth=25){
    d = 2*r + 1;
    hull(){
        cube([w,depth,h], center=true);
        reflect_x(){
            translate([w/2-0.5, 0, h/2-d/2]){
                rotate_x(90){
                    cylinder(d=d, h=depth, center=true, $fn=16);
                }
                cube([1,depth,d], center=true);
            }
            translate([w/2, 0, -r/2]){
                cube([2*r,depth,h-r], center=true);
            }
        }
    }
}

/* Cutouts to be subtracted from the casing of the actuators, to allow the actuator columns to be seen.

This is not used in the final microscope. It is only for modified bodies used for inspecting and
explaining the mechanism.

:param params: microscope parameters dictionary
*/
module open_actuator_cutouts(params){
    radius_y = key_lookup("leg_r",params) + actuating_nut_r(params);

    // x and y axes
    reflect_x(){
        rotate_z(45){
            translate_y(radius_y){
                // The transformations place the items here
                // with the z-axis transformed to the y-actuator column axis 

                // cut the outer face flat where the motor lugs are
                translate([-24/2, actuator_housing_xy_size().y / 2, 16.5]){
                    cube([24,25,25], center=false);
                }
                difference(){
                    union(){
                        translate_y(actuator_housing_xy_size().y / 2){
                            translate_z(25){
                                rounded_cutout_shape(h=7, depth=15);
                            }
                            translate_z(8.5){
                                rounded_cutout_shape(h=14.5, depth=15);
                            }
                        }
                    }
                    // Cut out just inside the actuator casing to make sure it is clear of the actuator column
                    screw_seat_outline(h=999,adjustment=-actuator_wall_t()-2*tiny(),center=true);
                }
            }
        }
    }
    // z-axis
    translate_y(z_nut_y(params)){
        rotate_x(z_actuator_tilt(params)){
            // The transformations place the items here
            // with the z-axis transformed to the z-actuator column
            // axis, including the axis tilt.

            // From this frame, rotate the cut-outs to be flat, so that slicing works well 
            // and place the centre at the edge of the actuator casing
            difference(){
                union(){
                    translate([0, actuator_housing_xy_size().y / 2, 25]){
                        rotate_x(-z_actuator_tilt(params)){
                            rounded_cutout_shape(h=5, depth=15);
                        }
                    }
                    translate([0, actuator_housing_xy_size().y / 2, 10.5]){
                        rotate_x(-z_actuator_tilt(params)){
                            rounded_cutout_shape(h=9.5, depth=15);
                        }
                    }
                }
                // Cut out just inside the actuator casing to make sure it is clear of the actuator column
                screw_seat_outline(h=999,adjustment=-actuator_wall_t()-2*tiny(),center=true);
            }
        }
    }
}

module actuator_walls_and_z_casing(params, z_axis=true){
    // These are the wall that link the actuators. And the casing for the
    // z-axis. This casing includes the mount for the illumination dovetail.
    xy_cable_tidies = key_lookup("include_motor_lugs",params);
    difference(){
        union(){
            add_hull_base(microscope_base_t()) {
                //link the XY actuators to the wall
                if (z_axis){
                    reflect_x(){
                        wall_inside_xy_actuators(params);
                    }
                }
                reflect_x(){
                    wall_outside_xy_actuators(params);
                }
                reflect_x(){
                    wall_between_actuators(params);
                }
                // outer profile of casing and anchor for the z axis
                if (z_axis){
                    cable_housing = xy_cable_tidies; // for the main body there are no z-cable tidies if there are no xy cable tidies
                    z_axis_casing(params, condenser_mount=true, cable_housing=cable_housing);
                }
            }
            reflect_x(){
                if (xy_cable_tidies){
                    side_housing(params, screw_hole_type="pilot");
                }
            }
            //lugs to bolt the microscope down to base
            mounting_hole_lugs(params);
        }
        //This also cuts the walls hence why it is two objects
        if (z_axis){
            z_axis_casing_cutouts(params);
            if (xy_cable_tidies){
                z_cable_housing_cutout(params);
            }
            else {
                z_housing_frame(params, y_actuator=true){
                    translate([1,-5,-2]){
                        cube([7,5,7], center=true);
                    }
                }
            }
        }
        xy_actuator_cut_outs(params);
        central_optics_cut_out(params);
    }
}

module body_logos(params, message1, message2){
    // The openflexure and opehardware logos. Plus a customisable message.
    xy_cable_tidies = key_lookup("include_motor_lugs",params);
    size = xy_cable_tidies? 0.25 : 0.24;
    ofm_logo_position = xy_cable_tidies?
                        [9,actuator_wall_h()-2-15*size,-0.5] :
                        [9.5,actuator_wall_h()-0-15*size,-0.5] ;
    oshwa_logo_position = xy_cable_tidies?
                        [-24.5, actuator_wall_h()-15*size, -0.5] :
                        [-27, actuator_wall_h()-3-15*size, -0.5] ;

    place_on_wall(params, is_y=false, housing=xy_cable_tidies){
        translate(ofm_logo_position){
            scale([size,size,10]){
                if (xy_cable_tidies){
                    openflexure_logo_above();
                }
                else {
                    openflexure_logo();
                }
            }
        }
    }

    place_on_wall(params, housing=xy_cable_tidies){
        translate(oshwa_logo_position){
            mirror([1,0,0]){
                scale([size,size,10]){
                    if (xy_cable_tidies){
                        oshw_logo_and_text(message1, message2);
                    }
                    else {
                        oshw_logo_and_text_beside(message1, message2);
                    }
                }
            }
        }
    }
}

module xy_only_body(params){
    // This is a version of the body with only xy actuators. It is not used in the microscope
    // but can be useful for other positioning systems.
    xy_positioning_system(params);
    difference(){
        actuator_walls_and_z_casing(params, z_axis=false);
        body_logos(params, "xy-only");
    }
}

/*This module creates the main body of the microscope, including the positioning mechanism.

:param params: microscope parameters dictionary
:param version_string: string of 1 or 2 lines, using \n as "first line\nsecond line". 
    Placed on the outer wall of the main body, under the open hardware logo
:param hash: string. placed on the inner wall of the main body
*/
module main_body(params, version_string, hash){
    // Split version_string into a list by line
    version_string_list = split_string_lines(version_string);
    // Check the list isn't longer than 2 lines (will produce an empty string if empty)
    assert(len(version_string_list) <= 2, "Can only have 1 or 2 lines in a version string.");
    // Get the lines and use "" as a fallback for line 2 if only 1 line is provided.
    version_line1 = version_string_list[0];
    version_line2 = len(version_string_list) == 1 ? "" : version_string_list[1];

    difference(){
        xy_positioning_system(params);
        z_axis_casing_cutouts(params);
        inner_wall_hash(params, hash);
    }

    //z axis - Only the actuator column is housed at this point
    //No lug brackets, they are in the z-casing already. Adding brackets
    //over the top would make them protrude into the access hole for the optics
    //fitting screw.
    complete_z_actuator(params, lug_brackets=false);

    difference(){
        actuator_walls_and_z_casing(params, z_axis=true);
        body_logos(params, version_line1, version_line2);
    }
}
