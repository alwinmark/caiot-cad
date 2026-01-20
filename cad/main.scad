include <params/_config.scad>;
include <params/_units.scad>;
include <params/_materials.scad>;

include <params/board/_board_common.scad>;
//include <params/board/raspi4_dummy.scad>;
//include <params/board/raspi5_dummy.scad>;

include <params/board/raspi4_dummy.scad>;

include <params/_variant_tower_8s.scad>;


//include <constraints.scad>;

include <components/board_dummy.scad>;
include <components/copper_ring.scad>;
include <components/thermal_pad.scad>;

include <assembly_skeleton.scad>;

SHOW_PADS = true;
SHOW_RING = true;
SHOW_LAMELLAS = true;




