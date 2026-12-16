# Gridfinity

[Gridfinity](https://gridfinity.xyz/) bins and baseplates for rCAD, as two feature types:

- **Gridfinity bin**: W × D grid units (42 mm), H height units (7 mm, from the bottom of the feet to
  the top of the walls) with the stacking lip on top; compartments across and front to back,
  a scoop along the front of each row, a label shelf along the back, magnet (6.5 × 2.4 mm) and M3
  screw holes in the feet; **Solid** fills it, to cut a tool's outline into.
- **Gridfinity baseplate**: W × D pockets; magnet holes, counterbored screw holes and weight pockets
  add the 6.4 mm floor underneath.

| | |
|---|---|
| ![2 × 3 × 6 bin](images/bin-2x3x6.png) | ![its scoops](images/bin-scoop.png) |
| ![feet with magnet holes](images/bin-feet.png) | ![3 × 2 baseplate](images/baseplate-3x2.png) |

A 2 × 3 × 6 bin is 83.5 × 125.5 × 46.4 mm (2·42 − 0.5, 3·42 − 0.5, 6·7 + 4.4): `tests/bin_2x3x6.rhai`
checks that, the label shelf, the scoop and the magnet holes. It slices in OrcaSlicer with no
supports (about 70 g of ABS, 1 h at 0.2 mm layers on a CoreXY).

## Where the dimensions come from

Gridfinity is Zack Freedman's open (MIT) modular storage system. The numbers here follow the
community specification as written down in kennetek's
[gridfinity-rebuilt-openscad](https://github.com/kennetek/gridfinity-rebuilt-openscad) (MIT),
[`src/core/standard.scad`](https://github.com/kennetek/gridfinity-rebuilt-openscad/blob/main/src/core/standard.scad):

| | value | there |
|---|---|---|
| grid pitch | 42 mm | `GRID_DIMENSIONS_MM` |
| bin cell | 41.5 mm, corner radius 3.75 | `BASE_TOP_DIMENSIONS`, `BASE_TOP_RADIUS` |
| foot profile | 0.8 × 45°, 1.8 vertical, 2.15 × 45° (4.75 mm) | `BASE_PROFILE` |
| base height | 7 mm (foot plus bridge) | `BASE_HEIGHT` |
| stacking lip | 0.7 × 45°, 1.8 vertical, 1.9 × 45° (4.4 mm) | `STACKING_LIP_LINE` |
| height unit | 7 mm, lip added on top | gridfinity-rebuilt-bins.scad |
| magnet hole | 6.5 × 2.4 mm | `MAGNET_HOLE_RADIUS`, `MAGNET_HOLE_DEPTH` |
| screw hole | 3 mm | `SCREW_HOLE_RADIUS` |
| hole position | 13 mm from the cell centre | `d_hole_from_side` (8) |
| baseplate floor, weight pocket | 6.4 mm; 21.4 × 4 mm; channels 8.5 × 4.25 × 2 | `bp_h_bot`, `bp_cut_*`, `bp_rcut_*` |
| baseplate screw counterbore | 5.5 × 3 mm, 3.35 mm clearance | `BASEPLATE_SCREW_COUNTERBORE_*`, `d_screw` |

The baseplate's outer corner radius (4 mm) and the screw-hole depth (6 mm) are this plugin's own
choices. Lids aren't included yet.
