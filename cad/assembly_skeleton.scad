include <volumes/_volume_common.scad>;
include <volumes/volume_mic_array.scad>;
include <volumes/volume_speaker.scad>;
include <volumes/volume_ir_emitter.scad>;
include <volumes/volume_person_sensor.scad>;
include <volumes/volume_usb_topmount.scad>;
include <volumes/volume_temp_sensor.scad>;
include <volumes/volume_power.scad>;

include <params/_layout_tower.scad>;
include <params/_variant_tower_8s.scad>;   // provides TOWER_SIDES etc.
include <lib/style.scad>;
include <lib/placement.scad>;
include <components/tower_reference.scad>;
include <components/board_dummy.scad>

// Ghost shell (temporary numbers)


include <params/board/_board_common.scad>;
include <params/board/raspi4_dummy.scad>;

rotate([0,0,360/16])tower_shell_ghost(n=TOWER_SIDES, r_inner=BOARD_WID_MM*1.1, wall=3, h=100);

style_pcb() translate([BOARD_WID_MM*1.1,-56/2,0]) rotate([0,-90,0]) board_dummy();
/*
// Speaker & power are usually centered
translate([-25,-25,Z_SPEAKER_MM]) volume_speaker(d_mm=50,h_mm=20);
translate([-20,-20,Z_POWER_MM])   volume_power();

// Radial-mounted components
style_electronics() on_side(TOWER_SIDES, SIDE_MIC, R_MOUNT_MM, Z_MIC_ARRAY_MM)
  rotate([0,0,90]) volume_mic_array();

style_electronics() on_side(TOWER_SIDES, SIDE_PERSON, R_MOUNT_MM, Z_PERSON_SENSOR_MM)
  volume_person_sensor(fov_deg=60, range_mm=3000);

style_electronics()  on_side(TOWER_SIDES, SIDE_IR, R_MOUNT_MM, Z_IR_MM)
  volume_ir_emitter(fov_deg=20, range_mm=500);

style_electronics() on_side(TOWER_SIDES, SIDE_TEMP, R_MOUNT_MM, Z_TEMP_SENSOR_MM)
  volume_temp_sensor();

on_side(TOWER_SIDES, SIDE_USB, R_MOUNT_MM, Z_USB_TOP_MM)
  volume_usb_topmount();
*/