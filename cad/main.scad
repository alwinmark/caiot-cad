include <params/_config.scad>;
include <params/_units.scad>;
include <params/_materials.scad>;

include <params/board/_board_common.scad>;
include <params/board/raspi4_dummy.scad>;
//<params/board/raspi5_dummy.scad>;

include <params/board/raspi4_dummy.scad>;

if (SELECT_VARIANT == "tower_4s") include <params/_variant_tower_4s.scad>;
if (SELECT_VARIANT == "tower_8s") include <params_variant_tower_8s.scad>;

//include <constraints.scad>;

include <components/board_dummy.scad>;

board_dummy(show_hat_clearance=true);
