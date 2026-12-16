// Baseplates are whole multiples of 42 mm; a floored one is 6.4 mm taller.
let d = new_document();
d.feature("custom", #{name: "Gridfinity baseplate", values: #{units_x: 4, units_y: 3, magnets: true, weighted: true}});
let bb = d.parts()[0].bbox_mm;
let size = [bb[1][0] - bb[0][0], bb[1][1] - bb[0][1], bb[1][2] - bb[0][2]];
let want = [168.0, 126.0, 4.75 + 6.4];
for i in 0..3 { if (size[i] - want[i]).abs() > 1e-3 { throw `size ${size} instead of ${want}`; } }
size
