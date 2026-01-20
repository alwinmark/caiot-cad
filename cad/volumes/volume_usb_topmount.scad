include <_volume_common.scad>;

// Represents: pogo-pin block + mating connector keepout volume
module volume_usb_topmount(pogo=[12,8,8], connector_keepout=[18,12,30]) {
    ghost_box(pogo);

    // keepout above for plug insertion / connector body
    translate([-(connector_keepout[0]-pogo[0])/2, -(connector_keepout[1]-pogo[1])/2, pogo[2]])
        ghost_box(connector_keepout);
}
