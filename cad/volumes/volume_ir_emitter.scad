include <_volume_common.scad>;

// IR emitter + forward keepout (line of sight)
module volume_ir_emitter(body=[12,12,8], fov_deg=20, range_mm=500) {
    ghost_box(body);

    // line-of-sight cone, positioned at front face center of body
    translate([body[0]/2, body[1]/2, body[2]/2])
        rotate([90,0,0])  // orient forward; adjust later in assembly
            ghost_fov_cone(range_mm=range_mm, fov_deg=fov_deg);
}
