// A feature script: its parameters are variables (lengths in mm, angles in degrees, counts as
// integers, bools); `points` and `normals` hold what the user picked. Return a shape or an array.
let b = cube_centered(width, width, height).move(0, 0, height / 2);
if round { b = b.fillet(min(2.0, height / 4)); }
b
