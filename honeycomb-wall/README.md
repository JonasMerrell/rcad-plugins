# Honeycomb Storage Wall

Panels and inserts for the [Honeycomb Storage Wall](https://www.printables.com/model/152592-honeycomb-storage-wall)
(HSW) by RostaP, as two feature types:

- **HSW panel**: columns × rows of hexagonal cells, 8 mm deep, lying on its back. Odd columns sit
  half a cell up, so panels of any size tile.
- **HSW insert**: a plug for one cell (a flange in the front recess, a body through the hole, six
  catches that click past the narrow part) with an optional hook, peg or hole through it. It prints
  standing on its back.

| | |
|---|---|
| ![5 × 4 panel](images/panel-5x4.png) | ![insert with a peg](images/insert-peg.png) |

The panel and insert slice in OrcaSlicer (a 5 × 4 panel is 109 × 106 × 8 mm, about 17 g of ABS);
a hook's upturned tip needs supports.

## Where the dimensions come from

The cell follows CameronBrooks11's MIT-licensed
[honeycomb-wall-scad](https://github.com/CameronBrooks11/honeycomb-wall-scad/blob/main/hsw.scad):

| | value | there |
|---|---|---|
| hole | 20 mm across flats | `hsw_hole` |
| wall around each hole | 1.8 mm (cells 23.6 mm apart) | `hsw_wall` |
| depth | 8 mm | `hsw_depth` |
| front recess | 22 mm across flats, 2 mm deep, widening from 5.1 mm | `hsw_lip`, `hsw_lip_depth`, `hsw_lock_z` |
| back chamfer | 0.4 × 0.5 mm | `hsw_back_chamfer_w`, `hsw_back_chamfer_h` |

The original model page couldn't be read when this was written, so check a printed insert against
your panels. The insert's catches and its clearance (`fit`, 0.15 mm a side) are this plugin's own:
print one and adjust **Clearance per side** and **Catch height** to your printer.
