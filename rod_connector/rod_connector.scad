$fn = 64;

gap = 0.3;
wall_thickness = 0.3;
depth = 2;
radius = 0.2;

module side_piece(radius, wall_thickness, depth) {
    difference() {
        translate([0, 0, depth / 2])
        cylinder(r=radius + wall_thickness, h=depth, center=true);

        translate([0, 0, depth / 2])
        cylinder(r=radius, h=depth + 0.001, center=true);
    }
}

module separator(radius, gap) {
    cylinder(r=radius, h=gap, center=true);
}

union() {
    rotate([-90, 0, 0])
    translate([0, 0, gap / 2])
    side_piece(radius, wall_thickness, depth);

    rotate([90, 0, 0])
    translate([0, 0, gap / 2])
    side_piece(radius, wall_thickness, depth);

    rotate([90, 0, 0])
    separator(wall_thickness + radius, gap + 0.002);
}