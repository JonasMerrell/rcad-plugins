// A macro: variables and features through the same operations as rCAD's MCP tools, so the result is
// an ordinary feature tree (variables plate_w, plate_d, plate_t; a dimensioned sketch; an extrude;
// a fillet) that stays editable after the command has run.
if width <= 2.0 * inset || depth <= 2.0 * inset { throw "the holes need the plate to be wider than twice the inset"; }
doc.variable("plate_w", width);
doc.variable("plate_d", depth);
doc.variable("plate_t", thickness);
let sk = doc.sketch("top", "Mounting plate");
sk.rect([0, 0], "plate_w", "plate_d");
for sx in [-1, 1] { for sy in [-1, 1] {
    sk.circle([sx * (width / 2.0 - inset), sy * (depth / 2.0 - inset)], hole);
} }
let first = doc.parts().len() == 0;
let id = doc.extrude(sk, "plate_t", #{op: if first { "new" } else { "add" }});
if corner > 0.0 {
    // the four vertical corner edges of the plate
    let edges = doc.edges(#{box: [[-width / 2.0 - 0.1, -depth / 2.0 - 0.1, thickness / 2.0 - 0.1], [width / 2.0 + 0.1, depth / 2.0 + 0.1, thickness / 2.0 + 0.1]]})
        .filter(|e| e.type == "line" && (e.start[0] - e.end[0]).abs() < 1e-6 && (e.start[1] - e.end[1]).abs() < 1e-6
            && (e.start[0].abs() - width / 2.0).abs() < 1e-6 && (e.start[1].abs() - depth / 2.0).abs() < 1e-6);
    doc.fillet(edges, corner);
}
`plate ${width} × ${depth} × ${thickness} mm`
