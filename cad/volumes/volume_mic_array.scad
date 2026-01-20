include <_volume_common.scad>;

// Mic array: PCB + acoustic keepout to outside openings
module volume_mic_array(pcb=[45,20,2], acoustic_keepout=[55,30,20]) {
    // PCB body
    ghost_box(pcb);

    // Acoustic keepout "towards outside" (you can align this later)
    translate([-5, -5, pcb[2]])
        ghost_box(acoustic_keepout);
}

