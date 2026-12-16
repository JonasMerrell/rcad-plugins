// A command: `doc` is the open document. Its functions add the same editable features as
// the MCP tools (doc.sketch, doc.extrude, doc.fillet, doc.tool(name, args) for any tool).
// The form's values are variables (`size`).
let sk = doc.sketch("top", "Plate");
sk.rect([0, 0], size, size);
for x in [-1, 1] { for y in [-1, 1] { sk.circle([x * size * 0.35, y * size * 0.35], 5); } }
doc.extrude(sk, 4, #{op: "new"});
"plate added"
