// A Honeycomb Storage Wall insert with a holder for the tool in the photo, made by the agent with rCAD's
// tools and the honeycomb-wall plugin's "HSW insert" feature.
if photo == "" { throw "choose a photo of the tool"; }
let prompt = measuring(reference) + `

Then make a Honeycomb Storage Wall holder for it:

1. Add the insert: add_feature kind "custom", params {name: "HSW insert", values: {}}. It stands on its back (z = 0, against the wall) and its front flange is the face at z = 8; the cell's centre is on the Z axis, and on the wall +Y is up. Cells are 20 mm hexagons 23.6 mm apart, so a holder wider than about 22 mm reaches over the neighbouring cells, which is fine.
2. On its front (z ≥ 8) design the holder from sketches and native features (extrude op "add", fillets), joined to the insert: ${style}. Size it from the measured outline with ${clearance} mm of clearance, so the tool goes in and comes out easily and can't fall out when the wall is vertical (gravity is −Y).
3. Keep it printable as it stands (back on the bed): no large overhangs facing down; chamfer or slope undersides at 45° where you can.
4. Name the part after the tool with set_part, render it in iso and from the front to check, and fix what doesn't fit.

Reply with the tool you saw, its measured size in mm, and how the holder holds it.`;
doc.agent(prompt, #{images: [photo]})
