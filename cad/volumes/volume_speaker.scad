include <_volume_common.scad>;

// Speaker: cylinder placeholder + resonance volume/port keepout
module volume_speaker(d_mm=50, h_mm=20, resonance_keepout=[60,60,50]) {
    ghost_cyl(h=h_mm, r=d_mm/2);

    // Resonance / air volume around speaker (very rough)
    translate([-resonance_keepout[0]/2, -resonance_keepout[1]/2, 0])
        ghost_box(resonance_keepout);
}
