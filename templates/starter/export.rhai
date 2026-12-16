// An exporter returns the file's text; rCAD writes it where the user chose.
let out = "";
for p in doc.parts() { out += `${p.name}\t${p.volume} mm³\n`; }
out
