// cad/volumes/_volume_common.scad

// Simple helpers for visualization volumes

module ghost_box(size=[10,10,10]) {
    %cube(size, center=false);
}

module ghost_cyl(h=10, r=5, fn=48) {
    %cylinder(h=h, r=r, $fn=fn);
}

// Simple field-of-view cone (approx)
// fov_deg: full angle
module ghost_fov_cone(range_mm=200, fov_deg=60, fn=64) {
    r = tan(fov_deg/2) * range_mm;
    %cylinder(h=range_mm, r1=0, r2=r, $fn=fn);
}

