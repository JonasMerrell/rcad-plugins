# Holders from a photo

Photograph a tool from above next to a ruler (or a credit card, a coin, anything of known size),
and Claude makes the holder in your Part Studio with rCAD's own tools:

- **Gridfinity bin from a photo**: a solid Gridfinity bin (from the [gridfinity](../gridfinity) plugin)
  just big enough for the tool, with a pocket shaped like it and a finger notch;
- **HSW holder from a photo**: a [Honeycomb Storage Wall](../honeycomb-wall) insert with a cradle, clip
  or slot for the tool on its front.

| the photo | the bin it made |
|---|---|
| ![a screwdriver next to a ruler](images/example-photo.jpg) | ![a 5 × 1 × 4 bin with a screwdriver-shaped pocket](images/example-bin.png) |

From that photo (a drawn test picture: the screwdriver is 173 mm long, its handle 28 mm wide) it measured
173 × 28 mm, chose a 5 × 1 × 4 bin and cut a 12 mm pocket with a 1 mm clearance and a finger notch,
in about a minute:

![the pocket from above](images/example-bin-top.png)

*HSW holder from a photo* on the same photo (about 2½ minutes) made an insert with a shelf the
shaft drops into through an 8 mm slot, the handle resting on top behind a 3 mm lip, on two 45° ribs so
it prints standing on its back:

![an HSW insert with a slotted shelf](images/example-hsw.png)

Everything it makes is ordinary features (the bin or insert, sketches, extrudes), so you can fix
the pocket by hand afterwards. The form asks for the photo, what the scale reference is, the pocket
depth, the clearance and anything else you want it to know.

It needs the **agent** permission: the commands ask Claude, with your sign-in (rCAD's Claude settings,
by default your Claude Code login), and that uses your Claude usage. It also needs the gridfinity and
honeycomb-wall plugins installed. Photos stay on your computer except for what goes to Claude with
the request.

Tips: take the photo straight from above in even light on a plain background, with the ruler next to
the tool and in the same plane; say what the reference is (`a ruler with millimetre marks`,
`a credit card, 85.6 × 54 mm`).
