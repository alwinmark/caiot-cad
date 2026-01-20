// Place an object centered on a specific side of a regular n-gon.
// r is distance from center to the side plane (approx inner radius).
module on_side(n, side_idx, r, z) {
    ang = 360*side_idx/n;
    // Move to side plane: rotate then translate in +X
    rotate([0,0,ang])
      translate([r, 0, z])
        children();
}
