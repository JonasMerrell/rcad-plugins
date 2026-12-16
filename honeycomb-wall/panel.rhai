// A Honeycomb Storage Wall panel: columns × rows of hexagonal cells, lying on its back (z = 0) with
// the fronts of the cells facing +Z, the first cell centred on the origin.
let nx = max(columns, 1);
let ny = max(rows, 1);
let cells = hsw_cells(nx, ny);
// the outline: every cell's outer hexagon, merged in 2D, then one extrusion
let outer = [];
for c in cells { outer.push(hsw_hex(c[0], c[1], 0.0, hsw_cell())); }
let plate = [];
for f in region_union(outer) { plate.push(extrude(f, [0, 0, hsw_depth()])); }
let panel = fuse(plate);
// the holes, each lofted through its profile
let holes = [];
for c in cells {
    let ws = [];
    for st in hsw_hole_steps() { ws.push(hsw_hex(c[0], c[1], st[0], st[1])); }
    holes.push(loft(ws, true));
}
panel.cut(holes).unify()
