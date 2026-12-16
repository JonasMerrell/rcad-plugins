// End to end: install the plugin, make a 2 × 3 × 6 bin in a new document, check its size against the
// spec (2·42 − 0.5 by 3·42 − 0.5 by 6·7 + 4.4 with the stacking lip) and its details, save it, remove
// the plugin, and open the document again: it rebuilds the same from its own copy of the script.
// ARGS[0] is this plugin's folder (`rcad plugin test` passes it).
let here = if ARGS.len() > 0 { ARGS[0] } else { throw "run me with `rcad plugin test`, or give the plugin's folder" };
let d = new_document();
d.tool("plugin_install", #{source: here, trust: true});
d.feature("custom", #{name: "Gridfinity bin", values: #{units_x: 2, units_y: 3, units_z: 6, compartments_x: 2, scoop: true, label: true, magnets: true}});
let p = d.parts();
if p.len() != 1 { throw `expected one part, got ${p.len()}`; }
let bb = p[0].bbox_mm;
let size = [bb[1][0] - bb[0][0], bb[1][1] - bb[0][1], bb[1][2] - bb[0][2]];
let want = [83.5, 125.5, 46.4];
for i in 0..3 { if (size[i] - want[i]).abs() > 1e-3 { throw `size ${size} instead of ${want}`; } }
if bb[0][2].abs() > 1e-6 { throw `it should stand on z = 0, not ${bb[0][2]}`; }
// the label shelf under the back wall's top, the scoop in the front corner, a magnet hole, the inside
let c = d.tool("classify_points", #{points: [[20, 58.5, 40.2], [20, -60.5, 8], [-34, -55, 1], [20, 0, 20]]});
let want_c = ["in", "in", "out", "out"];
for i in 0..4 { if c.points[i].result != want_c[i] { throw `point ${c.points[i].point} is ${c.points[i].result}, not ${want_c[i]}`; } }
d.save("bin-2x3x6.json");

d.tool("plugin_manage", #{id: "gridfinity", action: "remove"});
let listed = d.tool("plugins", #{});
if listed.installed.len() != 0 { throw "the plugin is still installed"; }
let again = open_document("bin-2x3x6.json");
let q = again.parts();
if q.len() != 1 || (q[0].volume_mm3 - p[0].volume_mm3).abs() > 1e-6 * p[0].volume_mm3 || to_json(q[0].bbox_mm) != to_json(p[0].bbox_mm) {
    throw `without the plugin it rebuilt as ${q} instead of ${p}`;
}
// the document says where its copy came from
let cf = again.describe().custom_features;
if cf.len() != 1 || cf[0].plugin.id != "gridfinity" || cf[0].plugin.version == "" { throw `custom_features: ${cf}`; }
// put the plugin back for the tests after this one
again.tool("plugin_install", #{source: here, trust: true});
#{size: size, volume_mm3: p[0].volume_mm3, rebuilt_without_plugin: true}
