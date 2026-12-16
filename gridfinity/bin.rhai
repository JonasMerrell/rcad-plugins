// A Gridfinity bin: units_x × units_y cells of 42 mm, units_z × 7 mm tall to the top of its walls
// (from the bottom of the feet), with the stacking lip on top (4.4 mm more), centred on the origin
// and standing on z = 0.
let nx = max(units_x, 1);
let ny = max(units_y, 1);
let nz = max(units_z, 2);
let p = gf_pitch();
let w = nx * p - gf_gap();
let d = ny * p - gf_gap();
let r = gf_top_r();
let h = nz * gf_unit();
let t = max(wall, 0.8);
let lip_h = if stacking_lip { gf_lip_h() } else { 0.0 };
let floor = gf_base_h();

// the feet, one per cell, and the body above them
let feet = [];
for c in gf_cells(nx, ny) { feet.push(gf_foot(c[0], c[1])); }
let body = extrude(gf_rr(0, 0, 4.75, w, d, r, 0.0), [0, 0, h + lip_h - 4.75]);
let bin = fuse([body] + feet);

// the inside: the walls, then under the lip a 45° support out to the lip's inside, then the lip
if !solid {
    let ws = [gf_rr(0, 0, floor, w, d, r, t)];
    if stacking_lip {
        let lip0 = gf_lip_steps()[0][1];
        ws.push(gf_rr(0, 0, h - (lip0 - t), w, d, r, t));
        for st in gf_lip_steps() { ws.push(gf_rr(0, 0, h + st[0], w, d, r, st[1])); }
        // past the top along the last 45° so the knife edge is clean
        ws.push(gf_rr(0, 0, h + lip_h + 1.0, w, d, r, -1.0));
    } else {
        ws.push(gf_rr(0, 0, h + 1.0, w, d, r, t));
    }
    bin = bin - loft(ws, true);
} else if stacking_lip {
    // a solid block (to cut a tool's outline into): only the lip is hollow
    let ws = [];
    for st in gf_lip_steps() { ws.push(gf_rr(0, 0, h + st[0], w, d, r, st[1])); }
    ws.push(gf_rr(0, 0, h + lip_h + 1.0, w, d, r, -1.0));
    bin = bin - loft(ws, true);
}

// compartments, scoops and label tabs
let iw = w - 2.0 * t;
let id = d - 2.0 * t;
let top = if stacking_lip { h - (gf_lip_steps()[0][1] - t) } else { h };
let cx = max(compartments_x, 1);
let cy = max(compartments_y, 1);
let extra = [];
if !solid {
    let dt = divider;
    for i in 1..cx {
        let x = -iw / 2.0 + i * iw / cx;
        extra.push(block([x - dt / 2.0, -id / 2.0, floor - 0.01], [x + dt / 2.0, id / 2.0, top]));
    }
    for j in 1..cy {
        let y = -id / 2.0 + j * id / cy;
        extra.push(block([-iw / 2.0, y - dt / 2.0, floor - 0.01], [iw / 2.0, y + dt / 2.0, top]));
    }
    for j in 0..cy {
        let y0 = -id / 2.0 + j * id / cy + if j > 0 { dt / 2.0 } else { 0.0 };
        let y1 = -id / 2.0 + (j + 1) * id / cy - if j < cy - 1 { dt / 2.0 } else { 0.0 };
        // a scoop along the front of each row: a quarter round filling the corner of floor and wall
        if scoop {
            let sr = min(scoop_radius, min(top - floor - 1.0, (y1 - y0) / 2.0));
            if sr > 0.5 {
                let fill = block([-iw / 2.0, y0 - 0.01, floor - 0.01], [iw / 2.0, y0 + sr, floor + sr]);
                let round = cylinder([-iw / 2.0 - 1.0, y0 + sr, floor + sr], [1, 0, 0], sr, iw + 2.0);
                extra.push(fill - round);
            }
        }
        // a label shelf along the back of each row, sloping at 36° underneath (gridfinity-rebuilt's tab)
        if label {
            let ld = min(label_depth, (y1 - y0) / 2.0);
            let drop = ld * 0.7265;   // tan(36°)
            let lw = if label_width > 0.0 { min(label_width, iw) } else { iw };
            let x0 = -lw / 2.0;
            let prof = polygon([[x0, y1 + 0.01, top], [x0, y1 - ld, top], [x0, y1 - ld, top - 0.8], [x0, y1 + 0.01, top - 0.8 - drop]]);
            let shelf = extrude(prof, [lw, 0, 0]);
            extra.push(shelf);
        }
    }
}
if extra.len() > 0 { bin = fuse([bin] + extra); }

// magnet and screw holes in the feet
let holes = [];
for c in gf_cells(nx, ny) {
    for s in gf_hole_spots(c) {
        if magnets { holes.push(cylinder([s[0], s[1], -1.0], [0, 0, 1], gf_magnet_d() / 2.0, gf_magnet_depth() + 1.0)); }
        if screws { holes.push(cylinder([s[0], s[1], -1.0], [0, 0, 1], gf_screw_d() / 2.0, gf_screw_depth() + 1.0)); }
    }
}
if holes.len() > 0 { bin = bin.cut(holes); }
bin.unify()
