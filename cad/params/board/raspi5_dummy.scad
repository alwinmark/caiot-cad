// params/boards/raspi5_dummy.scad
include <_board_common.scad>;

BOARD_NAME = "Raspberry Pi 5";

// CPU / thermal contact zone (ABSTRACTION, intentionally oversized)
CPU_ZONE_X_MM = 30;   // approx, tolerant
CPU_ZONE_Y_MM = 22;   // approx, tolerant
CPU_ZONE_L_MM = 26;
CPU_ZONE_W_MM = 26;
CPU_ZONE_H_MM = 3;

