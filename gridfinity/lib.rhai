// Gridfinity dimensions, shared by the baseplate and the bin.
//
// The numbers follow the community Gridfinity specification as written down in
// gridfinity-rebuilt-openscad by kennetek (MIT), src/core/standard.scad:
// https://github.com/kennetek/gridfinity-rebuilt-openscad/blob/main/src/core/standard.scad
// Gridfinity itself is Zack Freedman's open (MIT) system: https://gridfinity.xyz/specification/

fn gf_pitch() { 42.0 }            // GRID_DIMENSIONS_MM
fn gf_gap() { 0.5 }               // a bin is 41.5 per unit: BASE_TOP_DIMENSIONS
fn gf_unit() { 7.0 }              // height unit; a bin is 7·u tall to the top of its walls
fn gf_top_r() { 3.75 }            // BASE_TOP_RADIUS = 7.5 / 2
fn gf_plate_r() { 4.0 }           // baseplate outer corners (42 + 0.5 clearance around 3.75)
fn gf_base_h() { 7.0 }            // BASE_HEIGHT: foot plus the bridge that ties the feet together
fn gf_lip_h() { 4.4 }             // STACKING_LIP_LINE height
fn gf_hole_off() { 13.0 }         // l_grid / 2 - d_hole_from_side (8)
fn gf_magnet_d() { 6.5 }          // MAGNET_HOLE_RADIUS = 6.5 / 2
fn gf_magnet_depth() { 2.4 }      // MAGNET_HEIGHT + 2 layers
fn gf_screw_d() { 3.0 }           // SCREW_HOLE_RADIUS = 3 / 2
fn gf_screw_depth() { 6.0 }

// BASE_PROFILE [[0,0],[0.8,0.8],[0.8,2.6],[2.95,4.75]] as (height, inset from the 41.5 top outline)
fn gf_foot_steps() { [[0.0, 2.95], [0.8, 2.15], [2.6, 2.15], [4.75, 0.0]] }

// STACKING_LIP_LINE [[0,0],[0.7,0.7],[0.7,2.5],[2.6,4.4]] as (height above the wall top, inset of
// the lip's inside from the bin's outside): the knife edge is on the outside at the top
fn gf_lip_steps() { [[0.0, 2.6], [0.7, 1.9], [2.5, 1.9], [4.4, 0.0]] }

// A rounded rectangle at height z, `inset` in from a w × d outline with corner radius r0.
fn gf_rr(cx, cy, z, w, d, r0, inset) {
    let r = r0 - inset;
    rounded_rect(vec3(cx, cy, z), w - 2.0 * inset, d - 2.0 * inset, if r > 0.05 { r } else { 0.05 })
}

// One foot: the base profile lofted under a 41.5 cell, centred on (cx, cy), from z = 0.
fn gf_foot(cx, cy) {
    let s = gf_pitch() - gf_gap();
    let ws = [];
    for st in gf_foot_steps() { ws.push(gf_rr(cx, cy, st[0], s, s, gf_top_r(), st[1])); }
    loft(ws, true)
}

// Cell centres of an nx × ny grid centred on the origin.
fn gf_cells(nx, ny) {
    let out = [];
    let p = gf_pitch();
    for i in 0..nx { for j in 0..ny {
        out.push([(i - (nx - 1) / 2.0) * p, (j - (ny - 1) / 2.0) * p]);
    } }
    out
}

// The four hole positions of a cell.
fn gf_hole_spots(c) {
    let o = gf_hole_off();
    [[c[0] - o, c[1] - o], [c[0] + o, c[1] - o], [c[0] + o, c[1] + o], [c[0] - o, c[1] + o]]
}
