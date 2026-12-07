$fn = 64;

furniture_thickness = 1.22;
cable_thickness = 0.5;
height = 1.5;
arms_thickness = 0.2;
arms_length = 0.5;
base_thickness = 1.9;

module base(length, height, thickness) {
    translate([0, -thickness / 2, 0])
    cube([length, thickness, height], center=true);
}

module arm(length, height, thickness) {
    translate([0, length / 2 - 0.001, 0])
    cube([thickness, length, height], center=true);
}

module cable_hole(height, thickness) {
    cylinder(h=height + 0.001, r=thickness / 2, center=true);
}

base_length = furniture_thickness + 2 * arms_thickness;

difference() {
    base(base_length, height, base_thickness);
    cable_hole(height, cable_thickness);
}
translate([base_length / 2 - arms_thickness / 2, 0, 0])
arm(arms_length, height, arms_thickness);
translate([-base_length / 2 + arms_thickness / 2, 0, 0])
arm(arms_length, height, arms_thickness);