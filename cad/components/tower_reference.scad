module tower_polygon_2d(n=8, r=40) {
    // regular n-gon via polygon points
    pts = [ for (i=[0:n-1]) [ r*cos(360*i/n), r*sin(360*i/n) ] ];
    polygon(points=pts);
}

module tower_shell_ghost(n=8, side_width=56, wall=3, h=200) {
    // outer = inner + wall (approx; proper would offset, but good enough for ghost)
    
    r_inner = side_width * 1.3065;
    
    %linear_extrude(height=h)
      difference() {
        tower_polygon_2d(n=n, r=r_inner+wall);
        tower_polygon_2d(n=n, r=r_inner);
      }
}
