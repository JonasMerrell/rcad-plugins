// A 5 × 4 panel: 4·20.44 + 27.25 wide, 4·23.6 + 11.8 tall (odd columns half a cell up), 8 deep,
// with 20 mm holes where the cells are and the 22 mm front recess.
let d = new_document();
d.feature("custom", #{name: "HSW panel", values: #{columns: 5, rows: 4}});
let p = d.parts();
if p.len() != 1 { throw `expected one part, got ${p.len()}`; }
let bb = p[0].bbox_mm;
let size = [bb[1][0] - bb[0][0], bb[1][1] - bb[0][1], bb[1][2] - bb[0][2]];
let r = 23.6 / sqrt(3.0);
let want = [4.0 * 1.5 * r + 2.0 * r, 4.0 * 23.6 + 11.8, 8.0];
for i in 0..3 { if (size[i] - want[i]).abs() > 1e-3 { throw `size ${size} instead of ${want}`; } }
// in a hole, in the wall between two cells, in the front recess just outside the hole
let c = d.tool("classify_points", #{points: [[0, 0, 3], [0, 11.8 - 0.5, 3], [0, 10.6, 7.5], [0, 10.6, 3]]});
let want_c = ["out", "in", "out", "in"];
for i in 0..4 { if c.points[i].result != want_c[i] { throw `point ${c.points[i].point} is ${c.points[i].result}, not ${want_c[i]}`; } }
size
