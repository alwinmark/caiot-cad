include <_volume_common.scad>;

// Person sensor generic: body + FOV cone
module volume_person_sensor(body=[18,18,10], fov_deg=60, range_mm=3000) {
    ghost_box(body);

    translate([body[0]/2, body[1]/2, body[2]/2])
        rotate([90,0,0])
            ghost_fov_cone(range_mm=range_mm, fov_deg=fov_deg);
}
