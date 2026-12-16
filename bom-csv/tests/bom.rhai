// Not run here: exporters need a document open in rCAD; `rcad plugin test` runs the exporter on a
// generated document. This checks the CSV quoting on its own.
// a CSV cell, quoted when it holds a separator or a quote (Rhai's replace changes the string in place)
fn q(s) { let t = `${s}`; if t.contains(",") || t.contains(";") || t.contains("\"") { t.replace("\"", "\"\""); "\"" + t + "\"" } else { t } }
if q("a,b") != "\"a,b\"" { throw q("a,b"); }
if q("plain") != "plain" { throw q("plain"); }
"ok"
