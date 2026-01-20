// cad/lib/style.scad
// Central styling rules for debug readability (preview-focused)

STYLE_ALPHA_SOLID = 1.0;
STYLE_ALPHA_SEMI  = 0.45;  // for housings etc.
STYLE_ALPHA_GHOST = 0.20;  // keepouts (if not using %)

module style_pcb(alpha=STYLE_ALPHA_SOLID) {
  color([0.05, 0.35, 0.15], alpha) children(); // "PCB green"
}

module style_electronics(alpha=STYLE_ALPHA_SOLID) {
  color([0.15, 0.15, 0.15], alpha) children(); // dark components
}

module style_thermal_copper(alpha=STYLE_ALPHA_SOLID) {
  color([0.72, 0.36, 0.10], alpha) children(); // copper-ish
}

module style_thermal_aluminum(alpha=STYLE_ALPHA_SOLID) {
  color([0.75, 0.75, 0.78], alpha) children(); // aluminum/silver
}

module style_thermal_pad(alpha=STYLE_ALPHA_SOLID) {
  color([0.85, 0.25, 0.55], alpha) children(); // pad (pink/magenta)
}

module style_printed(alpha=STYLE_ALPHA_SEMI) {
  color([0.20, 0.55, 0.90], alpha) children(); // 3D-print plastic (blue)
}

module style_fasteners(alpha=STYLE_ALPHA_SOLID) {
  color([0.20, 0.20, 0.22], alpha) children(); // screws/inserts
}

module style_contacts(alpha=STYLE_ALPHA_SOLID) {
  color([0.95, 0.75, 0.10], alpha) children(); // gold-ish pogo/contact
}

module style_keepout() {
  // primary: use % for keepouts; fallback: low alpha
  color([1.0, 0.0, 0.0], STYLE_ALPHA_GHOST) children();
}

module style_fov() {
  color([1.0, 0.6, 0.0], STYLE_ALPHA_GHOST) children(); // orange ghost
}
