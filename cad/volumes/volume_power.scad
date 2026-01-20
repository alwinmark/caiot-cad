include <_volume_common.scad>;

// Generic power module volume
module volume_power(module_size=[35,25,12], wiring_keepout=[45,35,20]) {
    ghost_box(module_size);
    translate([-5,-5,module_size[2]])
        ghost_box(wiring_keepout);
}
