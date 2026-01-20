// params/boards/_board_common.scad

BOARD_LEN_MM = 85;
BOARD_WID_MM = 56;
BOARD_THICK_MM = 1.6;

// Raspberry Pi mounting holes (standard pattern, M2.5)
HOLE_DIA_MM = 2.75; // clearance for M2.5 (conservative)
HOLE_OFF_X_MM = 3.5;  // distance from left edge to hole center
HOLE_OFF_Y_MM = 3.5;  // distance from bottom edge to hole center
HOLE_SPACING_X_MM = 58.0;
HOLE_SPACING_Y_MM = 49.0;

// 40-pin GPIO header bounding box (clearance volume; not an exact model)
GPIO_X_MM = 7.0;               // approx from left edge (tolerant)
GPIO_Y_MM = BOARD_WID_MM - 6.0; // near top edge (tolerant)
GPIO_LEN_MM = 51.0;            // approx length of 2x20 header
GPIO_WID_MM = 6.0;             // approx width of header body
GPIO_H_MM  = 9.0;              // header body height (reference)

// HAT clearance volume above PCB (for enclosure constraints)
HAT_CLEARANCE_H_MM = 20;       // design target headroom
HAT_CLEARANCE_PAD_MM = 2.0;    // side tolerance margin


