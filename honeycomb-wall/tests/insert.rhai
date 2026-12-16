// Inserts with each option build as one solid that fits the cell: the flange 22 − 2·fit across
// flats and the body as long as the panel is deep.
for v in [#{}, #{hook_length: 25}, #{peg_length: 30}, #{hole_diameter: 8}, #{slot: 0}] {
    let d = new_document();
    d.feature("custom", #{name: "HSW insert", values: v});
    let p = d.parts();
    if p.len() != 1 { throw `${v}: expected one part, got ${p.len()}`; }
    let bb = p[0].bbox_mm;
    // it prints on its back: the back at z = 0, the flange's front at z = 8 (a hook or peg above)
    if bb[0][2].abs() > 1e-3 { throw `${v}: the back is at ${bb[0][2]}, not 0`; }
    if v.len() == 0 && (bb[1][2] - 8.0).abs() > 1e-3 { throw `the front is at ${bb[1][2]}, not 8`; }
}
let d = new_document();
d.feature("custom", #{name: "HSW insert", values: #{slot: 0}});
let bb = d.parts()[0].bbox_mm;
// corners of the 21.7 flange (across flats) are 21.7 / cos 30° apart
let across = bb[1][0] - bb[0][0];
if (across - 21.7 / cos(deg(30.0))).abs() > 1e-3 { throw `flange ${across} across corners`; }
across
