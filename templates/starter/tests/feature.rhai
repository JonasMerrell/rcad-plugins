// `rcad plugin test` runs every tests/*.rhai with the plugin installed; throw to fail.
let d = new_document();
d.feature("custom", #{name: "Starter block", values: #{width: 30}});
let p = d.parts();
if p.len() != 1 { throw `expected one part, got ${p.len()}`; }
let bb = p[0].bbox_mm;
let width = bb[1][0] - bb[0][0];
if (width - 30.0).abs() > 1e-6 { throw `width ${width}`; }
