# Bolt circle (Python)

An example of an **external-process plugin**: a program in any language that rCAD starts and talks
JSON-RPC 2.0 to over stdin/stdout (protocol `rcad-plugin/1`). This one is Python with only the
standard library; [`rcad_plugin.py`](rcad_plugin.py) is a small helper you can copy into your own.

It offers:

- a command, **Bolt circle flange**: a round flange with holes on a bolt circle, made by calling rCAD's
  tools back (`create_sketch`, `sketch_add`, `add_feature`), so the result is an ordinary sketch and
  extrude with the thickness in the variable `flange_t`;
- a form panel, **Bolt circle**, with *Check* (lists the hole positions) and *Add to the Part Studio*;
- a web panel, **Bolt circle help** (`help.html`), shown in rCAD's web viewer.

A program can do whatever your user account can, so this plugin asks for the `process` permission,
and rCAD doesn't start it until you trust it. It needs `python3` on the PATH.
