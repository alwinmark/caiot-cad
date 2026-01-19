/*
Thermal constraint: minimum copper thickness for ring-spreading

t_min = (Q * L) / (lambda * w * dT_max)

L = alpha * U
U = circumference of tower
A = w * t
*/

// ---- Inputs (from params)
lambda_copper = MATERIAL_LAMBDA_CU;        // W/(m*K)
Q_W = THERMAL_MAX_POWER_W;                 // W
dT_max_K = THERMAL_MAX_RING_DT_K;          // K
alpha = THERMAL_RING_ALPHA;                // 0.25..1.0

w_mm = COPPER_BAND_WIDTH_MM;               // mm
U_mm = TOWER_PERIMETER_MM;                 // mm
L_mm = alpha * U_mm;

// Convert mm -> m for formula consistency
mm_to_m = 0.001;
w_m = w_mm * mm_to_m;
L_m = L_mm * mm_to_m;

// Derived minimum thickness (m -> mm)
t_min_m = (Q_W * L_m) / (lambda_copper * w_m * dT_max_K);
t_min_mm = t_min_m / mm_to_m;

// Apply engineering floor (manufacturability + stiffness)
COPPER_BAND_THICKNESS_MM = max(t_min_mm, COPPER_BAND_THICKNESS_FLOOR_MM);

// Optional: sanity asserts (fail fast)
assert(COPPER_BAND_THICKNESS_MM <= COPPER_BAND_THICKNESS_CEIL_MM,
  str("Copper band too thick: ", COPPER_BAND_THICKNESS_MM, "mm. Check params/assumptions."));

