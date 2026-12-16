"""Bolt circle: an example process plugin in Python. It adds a round flange with holes on a bolt
circle to the open document, through rCAD's own tools, so the result is ordinary editable features."""

import math
from rcad_plugin import Plugin

p = Plugin("Bolt circle", "1.0.0")

FIELDS = [
    {"name": "diameter", "label": "Flange diameter", "kind": "length", "default": 80},
    {"name": "thickness", "label": "Thickness", "kind": "length", "default": 6},
    {"name": "pcd", "label": "Bolt circle diameter", "kind": "length", "default": 60},
    {"name": "holes", "label": "Holes", "kind": "count", "default": 6},
    {"name": "hole", "label": "Hole diameter", "kind": "length", "default": 6.6},
    {"name": "bore", "label": "Centre bore (0: none)", "kind": "length", "default": 20},
]


def positions(v):
    r = v["pcd"] / 2
    return [[round(r * math.cos(2 * math.pi * i / v["holes"]), 4), round(r * math.sin(2 * math.pi * i / v["holes"]), 4)] for i in range(int(v["holes"]))]


def check(v):
    if v["holes"] < 1:
        raise ValueError("give at least one hole")
    if v["pcd"] + v["hole"] >= v["diameter"]:
        raise ValueError("the holes don't fit inside the flange: make the bolt circle smaller")
    if v["bore"] and v["bore"] >= v["pcd"] - v["hole"]:
        raise ValueError("the centre bore runs into the holes")


def build(rcad, v):
    check(v)
    rcad.tool("set_variable", {"name": "flange_t", "expr": str(v["thickness"])})
    sk = rcad.tool("create_sketch", {"plane": "top", "name": "Bolt circle"})["sketch_id"]
    items = [{"type": "circle", "center": [0, 0], "radius": v["diameter"] / 2, "dims": True}]
    items += [{"type": "circle", "center": c, "radius": v["hole"] / 2, "dims": True} for c in positions(v)]
    if v["bore"]:
        items.append({"type": "circle", "center": [0, 0], "radius": v["bore"] / 2, "dims": True})
    rcad.tool("sketch_add", {"sketch_id": sk, "items": items})
    first = len(rcad.tool("describe")["parts"]) == 0
    rcad.tool("add_feature", {"kind": "extrude", "params": {"profiles": [{"sketch": sk}], "depth": "flange_t", "op": "new" if first else "add"}})
    rcad.log("flange with %d holes" % v["holes"])
    return {"message": "a %g mm flange with %d × Ø%g holes on Ø%g" % (v["diameter"], v["holes"], v["hole"], v["pcd"])}


@p.command("Bolt circle flange", "A round flange with holes on a bolt circle, as editable features.", inputs=FIELDS)
def flange(rcad, inputs):
    return build(rcad, inputs)


def panel_action(rcad, action, values):
    if action == "check":
        check(values)
        return {"message": "holes at " + ", ".join("(%g, %g)" % tuple(c) for c in positions(values))}
    return build(rcad, values)


p.panel({"id": "bolt-circle", "title": "Bolt circle", "kind": "form", "text": "A flange with holes on a bolt circle.",
         "fields": FIELDS, "actions": [{"id": "check", "label": "Check"}, {"id": "add", "label": "Add to the Part Studio"}]}, panel_action)
p.panel({"id": "help", "title": "Bolt circle help", "kind": "web", "file": "help.html"})

if __name__ == "__main__":
    p.run()
