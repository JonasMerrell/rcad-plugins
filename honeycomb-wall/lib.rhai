// Honeycomb Storage Wall (HSW) dimensions, shared by the panel and the inserts.
//
// HSW is RostaP's design (https://www.printables.com/model/152592-honeycomb-storage-wall). The numbers
// here follow CameronBrooks11's MIT-licensed OpenSCAD version, hsw.scad:
// https://github.com/CameronBrooks11/honeycomb-wall-scad/blob/main/hsw.scad
// (the original's page couldn't be checked when this was written; tell us if a number differs).

fn hsw_hole() { 20.0 }         // hsw_hole: the cell's hole across flats
fn hsw_wall() { 1.8 }          // hsw_wall: around each hole; cells sit wall to wall, 23.6 apart
fn hsw_depth() { 8.0 }         // hsw_depth: back to front
fn hsw_lock_z() { 5.1 }        // hsw_lock_z: where the hole starts widening to the front lip
fn hsw_lip() { 1.0 }           // hsw_lip: the front opening is 1 mm wider each side (22 across flats)
fn hsw_lip_depth() { 2.0 }     // hsw_lip_depth
fn hsw_back_chamfer_w() { 0.4 } // against elephant's foot
fn hsw_back_chamfer_h() { 0.5 }

fn hsw_cell() { hsw_hole() + 2.0 * hsw_wall() }    // 23.6 across flats
fn hsw_r(af) { af / sqrt(3.0) }                     // a hexagon's corner radius from its size across flats
fn hsw_pitch_x() { 1.5 * hsw_r(hsw_cell()) }        // columns
fn hsw_pitch_y() { hsw_cell() }                     // rows; odd columns sit half a row up

// A hexagon (corners at 0° and 180°, flats top and bottom) of size `af` across flats at (x, y, z).
fn hsw_hex(x, y, z, af) {
    let r = hsw_r(af);
    let pts = [];
    for k in 0..6 {
        let a = deg(60.0 * k);
        pts.push([x + r * cos(a), y + r * sin(a), z]);
    }
    polygon(pts)
}

// The hole's profile as (z from the back, across flats).
fn hsw_hole_steps() {
    let h = hsw_hole();
    let front = h + 2.0 * hsw_lip();
    [[-0.5, h + 2.0 * hsw_back_chamfer_w()], [0.0, h + 2.0 * hsw_back_chamfer_w()], [hsw_back_chamfer_h(), h], [hsw_lock_z(), h],
     [hsw_depth() - hsw_lip_depth(), front], [hsw_depth() + 0.5, front]]
}

// Cell centres of a panel of nx columns × ny rows, the first at the origin.
fn hsw_cells(nx, ny) {
    let out = [];
    for i in 0..nx { for j in 0..ny {
        out.push([i * hsw_pitch_x(), j * hsw_pitch_y() + if i % 2 == 1 { hsw_pitch_y() / 2.0 } else { 0.0 }]);
    } }
    out
}
