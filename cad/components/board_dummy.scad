

module board_pcb() {
    // PCB block
    cube([BOARD_LEN_MM, BOARD_WID_MM, BOARD_THICK_MM], center=false);
}

module board_holes() {
    // 4x mounting holes
    for (dx = [0, HOLE_SPACING_X_MM]) {
        for (dy = [0, HOLE_SPACING_Y_MM]) {
            translate([HOLE_OFF_X_MM + dx, HOLE_OFF_Y_MM + dy, -1])
                cylinder(h=BOARD_THICK_MM + 2, d=HOLE_DIA_MM, $fn=32);
        }
    }
}

module gpio_header_bbox() {
    // A conservative bounding box for the 40-pin header
    translate([GPIO_X_MM, GPIO_Y_MM - GPIO_WID_MM, BOARD_THICK_MM])
        cube([GPIO_LEN_MM, GPIO_WID_MM, GPIO_H_MM], center=false);
}

module hat_clearance_bbox() {
    // Clearance volume above PCB for any HAT/stacked header
    translate([0 - HAT_CLEARANCE_PAD_MM, 0 - HAT_CLEARANCE_PAD_MM, BOARD_THICK_MM])
        cube([BOARD_LEN_MM + 2*HAT_CLEARANCE_PAD_MM,
              BOARD_WID_MM + 2*HAT_CLEARANCE_PAD_MM,
              HAT_CLEARANCE_H_MM],
             center=false);
}

module cpu_contact_zone() {
    // Abstract thermal contact zone
    translate([CPU_ZONE_X_MM, CPU_ZONE_Y_MM, BOARD_THICK_MM])
        cube([CPU_ZONE_L_MM, CPU_ZONE_W_MM, CPU_ZONE_H_MM], center=false);
}

module board_dummy(show_hat_clearance=false, show_gpio=true, show_cpu=true) {
    difference() {
        board_pcb();
        board_holes();
    }

    if (show_gpio) gpio_header_bbox();
    if (show_cpu)  cpu_contact_zone();

    // Only enable this in debug mode; it's intentionally big.
    if (show_hat_clearance) %hat_clearance_bbox();
}

