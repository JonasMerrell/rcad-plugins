// A Gridfinity baseplate: units_x × units_y pockets on the 42 mm grid, centred on the origin, the
// top at the height of the base profile (4.75 mm) above its floor. Plain plates are open at the
// bottom; magnets, screws or weights add a 6.4 mm floor (bp_h_bot) underneath.
let nx = max(units_x, 1);
let ny = max(units_y, 1);
let p = gf_pitch();
let w = nx * p;
let d = ny * p;
let prof = 4.75;
let floored = magnets || screws || weighted;
let bot = if floored { 6.4 } else { 0.0 };     // bp_h_bot
let plate = extrude(gf_rr(0, 0, 0, w, d, gf_plate_r(), 0.0), [0, 0, bot + prof]);

// each pocket: the foot's profile on the 42 mm outline: 0.25 mm clearance around a 41.5 mm foot
let pockets = [];
for c in gf_cells(nx, ny) {
    let ws = [];
    let below = if floored { bot } else { -1.0 };
    ws.push(gf_rr(c[0], c[1], below, p, p, gf_plate_r(), 2.95));
    for st in gf_foot_steps() { ws.push(gf_rr(c[0], c[1], bot + st[0], p, p, gf_plate_r(), st[1])); }
    ws.push(gf_rr(c[0], c[1], bot + prof + 1.0, p, p, gf_plate_r(), -1.0));
    pockets.push(loft(ws, true));
    for s in gf_hole_spots(c) {
        if magnets { pockets.push(cylinder([s[0], s[1], bot - gf_magnet_depth()], [0, 0, 1], gf_magnet_d() / 2.0, gf_magnet_depth() + 0.5)); }
        if screws {
            // through, with a counterbore from below (BASEPLATE_SCREW_COUNTERBORE 5.5 × 3)
            pockets.push(cylinder([s[0], s[1], -1.0], [0, 0, 1], 3.35 / 2.0, bot + 2.0));
            pockets.push(cylinder([s[0], s[1], -1.0], [0, 0, 1], 5.5 / 2.0, 3.0 + 1.0));
        }
    }
    if weighted {
        // bp_cut_size 21.4 square, bp_cut_depth 4, from below; channels bp_rcut 8.5 × 4.25 × 2 at 10 mm
        pockets.push(block([c[0] - 10.7, c[1] - 10.7, -1.0], [c[0] + 10.7, c[1] + 10.7, 4.0]));
        for k in 0..4 {
            let ch = block([-4.25, 7.875, -1.0], [4.25, 12.125 + 4.0, 2.0]);
            pockets.push(ch.rotate([0, 0, 0], [0, 0, 1], 90 * k).translate([c[0], c[1], 0]));
        }
    }
}
(plate.cut(pockets)).unify()
