// The command through the MCP tool, as an agent would run it: a 4-hole flange, 80 across and 6 thick,
// with the holes and centre bore cut out of it.
let d = new_document();
d.tool("plugin_run", #{plugin: "bolt-circle", command: "Bolt circle flange", inputs: #{holes: 4}});
let p = d.parts();
if p.len() != 1 { throw `expected one part, got ${p.len()}`; }
let bb = p[0].bbox_mm;
let size = [bb[1][0] - bb[0][0], bb[1][1] - bb[0][1], bb[1][2] - bb[0][2]];
if (size[0] - 80.0).abs() > 1e-3 || (size[2] - 6.0).abs() > 1e-3 { throw `size ${size}`; }
let pi = 3.141592653589793;
let want = pi * (40.0 * 40.0 - 10.0 * 10.0 - 4.0 * 3.3 * 3.3) * 6.0;
if (p[0].volume_mm3 - want).abs() > 0.5 { throw `volume ${p[0].volume_mm3}, expected ${want}`; }
// a bad combination comes back as the plugin's own error
let msg = "no error";
try { d.tool("plugin_run", #{plugin: "bolt-circle", command: "Bolt circle flange", inputs: #{pcd: 79}}); } catch (e) { msg = `${e}`; }
if !msg.contains("don't fit") { throw `expected the plugin's error, got ${msg}`; }
#{size: size, volume_mm3: p[0].volume_mm3}
