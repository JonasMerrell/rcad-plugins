// A Gridfinity bin with a pocket shaped like the tool in the photo, made by the agent with rCAD's tools
// and the gridfinity plugin's "Gridfinity bin" feature, so the result is ordinary editable features.
if photo == "" { throw "choose a photo of the tool"; }
let height = if height_units > 0 {
    `units_z ${height_units}`
} else {
    `the smallest units_z with units_z × 7 ≥ ${depth} + 10 (the 7 mm base plus at least 3 mm of floor under the pocket)`
};
let prompt = measuring(reference) + `

Then make a Gridfinity bin that holds the tool:

1. Add the bin: add_feature kind "custom", params {name: "Gridfinity bin", values: {units_x, units_y, units_z, solid: true, stacking_lip: true}}. A bin is 42·n − 0.5 mm per side; choose units_x and units_y (rotate the tool 90° if that needs fewer units) so the outline plus ${clearance} mm all round plus at least 4 mm of wall fits. Height: ${height}.
2. The bin is centred on the origin and its solid top is the face at z = 7·units_z. Sketch on that face: the tool's outline, centred in the bin and turned the way you chose, grown by ${clearance} mm all round (closed polyline or spline items in mm). Extrude it as a cut: op "remove", depth ${depth}, into the bin (check the direction: the pocket must go down into the bin, not up).
3. Add a finger notch so the tool can be lifted out: a circle about 20 mm across centred on the pocket's edge at the tool's widest part (or its handle), cut ${depth} mm deep the same way.
4. Name the part after the tool ("Screwdriver holder", …) with set_part, render it from above and in iso to check the pocket follows the outline, and fix what doesn't.
` + if notes != "" { `
Also: ${notes}
` } else { "" } + `
Reply with the tool you saw, its measured length and width in mm, and the bin's size in units.`;
doc.agent(prompt, #{images: [photo]})
