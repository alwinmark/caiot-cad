/*
  Copper stripe which has to be bend to get in shape.
*/

module rounded_polygon_2d(n=8, r=40, corner_r=2) {
  minkowski() {
    tower_polygon_2d(n=n, r=r - corner_r);
    circle(r=corner_r, $fn=24);
  }
}

module ring_rounded_octagon(n=8, r_mid=38, band_w=20, h=10, corner_r=2) {
  linear_extrude(height=h)
    difference() {
      rounded_polygon_2d(n=n, r=(r_mid + band_w/2), corner_r=corner_r);
      rounded_polygon_2d(n=n, r=(r_mid - band_w/2), corner_r=corner_r);
    }
}
