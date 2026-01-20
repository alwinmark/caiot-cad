include <_volume_common.scad>;

// Temp sensor body + isolated channel to outside air
module volume_temp_sensor(body=[8,8,3], channel=[10,10,30]) {
    ghost_box(body);

    // channel/duct keepout
    translate([-(channel[0]-body[0])/2, -(channel[1]-body[1])/2, body[2]])
        ghost_box(channel);
}