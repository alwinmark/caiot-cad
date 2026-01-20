include <params/_materials.scad>
include <params/_units.scad>
include <params/_variant_tower_8s.scad>
include <params/_lamella.scad>

/*
Thermal constraint: minimum copper thickness for local ring-spreading
(two symmetric sink panels left/right)

Model:
------
We treat the copper ring as a *local heat spreader*, not a full-perimeter heat bus.

1D conduction (Fourier):
  ΔT = (Q * L) / (λ * A),  with A = w * t

For two symmetric paths (left + right) to the first two sink panels:
- heat splits approximately: Q/2 per path
- identical path length L per side
=> equivalent to a parallel thermal resistance -> factor 2 in denominator:

  t_min = (Q_ring * L) / (λ * w * ΔT_max * N_paths)

Where:
- Q_ring = fraction of total power that actually enters the ring as spreader load
- L is the *local* path length to the first sink panels (capped), not alpha * perimeter
- N_paths = 2 for symmetric left/right, 1 if only one sink panel is used
*/

// ---- Inputs (from params)
lambda_copper = MATERIAL_LAMBDA_CU;        // W/(m*K)

// Total worst-case power (system or hotspot, depending on your definition in params)
Q_total_W = THERMAL_MAX_POWER_W;           // W

// Only a fraction enters the ring as "spreader transport" (NOT the full system power around the perimeter)
THERMAL_RING_Q_FRACTION = 0.30;            // typical 0.2..0.5 (tune with measurements)
Q_ring_W = Q_total_W * THERMAL_RING_Q_FRACTION;

dT_max_K = THERMAL_MAX_RING_DT_K;          // K, allowed temp drop along ring path (start e.g. 5..10K)

// Number of symmetric sink panels (paths in parallel)
RING_ACTIVE_PANELS = 2;                    // 1 or 2 (default 2)

// Geometry
w_mm = COPPER_BAND_WIDTH_MM;               // mm (band width, e.g., CPU contact width)

// Local ring path length to first sink panels:
// default: half a tower side length (center -> corner), capped to avoid unrealistic long transport
THERMAL_RING_L_CAP_MM = 60;                // mm (engineering cap; tune)
L_mm = min(TOWER_SIDE_LENGTH_MM / 2, THERMAL_RING_L_CAP_MM);

// Convert mm -> m for formula consistency
mm_to_m = 0.001;
w_m = w_mm * mm_to_m;
L_m = L_mm * mm_to_m;

// Derived minimum thickness (m -> mm)
t_min_m = (Q_ring_W * L_m) / (lambda_copper * w_m * dT_max_K * RING_ACTIVE_PANELS);
t_min_mm = t_min_m / mm_to_m;

// Apply engineering floor (manufacturability + stiffness)
COPPER_BAND_THICKNESS_MM = max(t_min_mm, COPPER_BAND_THICKNESS_FLOOR_MM);

echo("Copper_band-thickness", COPPER_BAND_THICKNESS_MM);

// Optional: sanity asserts (fail fast)
assert(COPPER_BAND_THICKNESS_MM <= COPPER_BAND_THICKNESS_CEIL_MM,
  str(
    "Copper band too thick: ", COPPER_BAND_THICKNESS_MM, "mm. ",
    "Check Q_total_W=", Q_total_W, "W, Q_fraction=", THERMAL_RING_Q_FRACTION,
    ", L_mm=", L_mm, "mm, dT_max_K=", dT_max_K, "K, paths=", RING_ACTIVE_PANELS
  )
);



/*
===============================================================================
Thermal Constraint – Required External Surface Area (Natural Convection)
===============================================================================

We estimate the minimum required effective surface area A_req for passive cooling
by natural convection:

  Q = h * A * ΔT  =>  A_req = Q / (h * ΔT)

This is a first-order engineering estimate. It is conservative if:
- h is chosen conservatively (e.g., 5..8 W/m^2K)
- radiation is neglected (optional bonus)
- fin efficiency is assumed ~1 (we can add a factor later)
*/

// ---------------- Inputs (params)
THERMAL_Q_MAX_W = 15.0;            // Worst-case total heat to dissipate [W]
THERMAL_DELTA_T_MAX_K = 25.0;      // Allowed surface-to-ambient delta [K]
THERMAL_H_W_M2K = 7.0;             // Natural convection coefficient [W/m^2K] (conservative)

// ---------------- Required area
A_REQ_M2 = THERMAL_Q_MAX_W / (THERMAL_H_W_M2K * THERMAL_DELTA_T_MAX_K);

// Apply safety margin (unknowns: fin efficiency, airflow, mounting losses)
THERMAL_AREA_SAFETY = 1.5;
A_REQ_M2_SAFETY = A_REQ_M2 * THERMAL_AREA_SAFETY;


H = LAMELLA_HEIGHT_MM * mm_to_m;
W = LAMELLA_WIDTH_MM  * mm_to_m;
D = LAMELLA_FIN_DEPTH_MM * mm_to_m;

A_SIDE_M2 =
    (H * W) +                       // base exposed area per side (simplified)
    (2 * LAMELLA_FIN_COUNT * (H * D)); // both sides of each fin

A_TOTAL_M2 = LAMELLA_SIDES_ACTIVE * A_SIDE_M2;

// ---------------- Constraint check
assert(
  A_TOTAL_M2 >= A_REQ_M2_SAFETY,
  str("Insufficient lamella area. Have=", A_TOTAL_M2,
      " m^2, need=", A_REQ_M2_SAFETY, " m^2 (with safety).")
);
