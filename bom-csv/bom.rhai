// An exporter returns the file's text; rCAD writes it where the user chose (no file permission needed).
let sep = if separator == "" { "," } else { separator };
// a CSV cell, quoted when it holds a separator or a quote (Rhai's replace changes the string in place)
fn q(s) { let t = `${s}`; if t.contains(",") || t.contains(";") || t.contains("\"") { t.replace("\"", "\"\""); "\"" + t + "\"" } else { t } }
fn join(cells, sep) { let out = ""; for i in 0..cells.len() { if i > 0 { out += sep; } out += cells[i]; } out }
let mass = doc.tool("mass_properties", #{});
let rows = [join(["part", "material", "volume_mm3", "mass_g", "size_x_mm", "size_y_mm", "size_z_mm"], sep)];
let parts = doc.parts();
for i in 0..parts.len() {
    let p = parts[i];
    let bb = p.bbox_mm;
    let m = if mass.parts.len() > i { mass.parts[i] } else { #{} };
    let cells = [q(p.name), q(m.material ?? ""), `${p.volume_mm3}`, `${m.mass_g ?? ""}`,
        `${bb[1][0] - bb[0][0]}`, `${bb[1][1] - bb[0][1]}`, `${bb[1][2] - bb[0][2]}`];
    rows.push(join(cells, sep));
}
join(rows, "\n") + "\n"
