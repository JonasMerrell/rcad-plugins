// An insert for one HSW cell, standing on its back (z = 0, the side against the wall) as it prints, its
// front (what faces you on the wall) up: a
// flange that sits in the cell's front recess, a body through the hole, and six small catches that
// click past the hole's narrowest part and hold behind it. Optional: a hook or a peg on the front,
// or a hole through it (a screwdriver, a pen, a screw into the wall).
//
// The catches are rCAD's own design (the published numbers stop at the cell): print one and adjust
// `fit` (clearance per side) and `catch_height` (how far each catch stands out) to your printer.
let lip = hsw_hole() + 2.0 * hsw_lip() - 2.0 * fit;      // 22 − 2·fit across flats
let body = hsw_hole() - 2.0 * fit;
let flange_t = hsw_lip_depth();
// the body reaches from the flange to the back face of the panel
let body_l = hsw_depth() - flange_t;
let shape = extrude(hsw_hex(0, 0, 0, lip), [0, 0, flange_t]) + extrude(hsw_hex(0, 0, flange_t, body), [0, 0, body_l]);
// catches: a ramp on each flat near the back that stands out by `catch_height` where the hole widens
// again at the panel's back (its 0.4 × 0.5 chamfer), sloped so it slides in
let catches = [];
let rf = body / 2.0;       // centre to flat
for k in 0..6 {
    let a = deg(30.0 + 60.0 * k);
    let n = [cos(a), sin(a), 0.0];
    let t = [-sin(a), cos(a), 0.0];
    let w = 5.0;
    let z0 = flange_t + body_l - 2.2;
    let z1 = flange_t + body_l;
    let p = |s, d, z| [n[0] * (rf + d) + t[0] * s, n[1] * (rf + d) + t[1] * s, z];
    let prof = polygon([p.call(-w / 2.0, -0.01, z0), p.call(-w / 2.0, catch_height, z1 - hsw_back_chamfer_h()), p.call(-w / 2.0, catch_height, z1), p.call(-w / 2.0, -0.01, z1)]);
    catches.push(extrude(prof, [t[0] * w, t[1] * w, 0.0]));
}
shape = fuse([shape] + catches);
// a slot across the body so the catches can flex inward
if slot > 0.0 {
    shape = shape - block([-slot / 2.0, -body, flange_t + 1.0], [slot / 2.0, body, flange_t + body_l + 1.0]);
    shape = shape - block([-body, -slot / 2.0, flange_t + 1.0], [body, slot / 2.0, flange_t + body_l + 1.0]);
}
// on the front (z < 0, away from the wall)
if hook_length > 0.0 {
    let d = hook_diameter;
    let arm = cylinder([0, -lip / 4.0, 0.5], [0, 0, -1], d / 2.0, hook_length + 0.5);
    let up = cylinder([0, -lip / 4.0, -hook_length], [0, 1, 0], d / 2.0, min(12.0, lip / 2.0)).translate([0, 0, 0]);
    let tip = sphere_at([0, -lip / 4.0, -hook_length], d / 2.0);
    let tip2 = sphere_at([0, -lip / 4.0 + min(12.0, lip / 2.0), -hook_length], d / 2.0);
    shape = fuse([shape, arm, up, tip, tip2]);
}
if peg_length > 0.0 {
    shape = shape + cylinder([0, 0, 0.5], [0, 0, -1], peg_diameter / 2.0, peg_length + 0.5);
}
if hole_diameter > 0.0 {
    shape = shape - cylinder([0, 0, -peg_length - hook_length - 1.0], [0, 0, 1], hole_diameter / 2.0, 100.0);
}
// as built the front is at z = 0 and the back at z = 8: turn it over to print on its back
shape.mirror([0, 0, 0], [0, 0, 1]).translate([0, 0, hsw_depth()]).unify()
