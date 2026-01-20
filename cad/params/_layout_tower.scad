// params/layout/layout_tower.scad

// Vertical placement (Z)
Z_SPEAKER_MM        = 35;
Z_POWER_MM          = 70;
Z_TEMP_SENSOR_MM    = 120;
Z_MIC_ARRAY_MM      = 160;
Z_PERSON_SENSOR_MM  = 165;
Z_IR_MM             = 165;
Z_USB_TOP_MM        = 180;

// Radial placement (which side index and radial offset)
SIDE_MIC     = 0;
SIDE_PERSON  = 1;
SIDE_IR      = 7;
SIDE_TEMP    = 3;
SIDE_USB     = 0;

// How far from center to place the component reference point
R_MOUNT_MM   = 30;   // preliminary; will be derived once inner radius exists
