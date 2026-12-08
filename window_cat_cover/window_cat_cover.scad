$fn = 64;
base_width = 6;
base_height = 5.1;
base_depth = 2;
clamp_length = 2;
clamp_arm_thickness = 0.3;
clamp_width = 5;
clamp_thickness = 0.5;
clamp_gap = 0.6;

module base(width, height, depth) {
    cube([width, depth, height], center=true);
}

module arm(length, thickness, width) {
    translate([-width / 2, -length * 2, 0])
    cube([width, length, thickness]);
}

module clamp_base(thickness, width, height) {
    translate([0, 0, height / 2])
    cube([width, thickness, height], center=true);
}

module clamp(length, thickness, arm_thickness, clamp_width, gap) {
    color("red")
    clamp_base(thickness, clamp_width, gap + arm_thickness * 2);

    color("green")
    translate([0, length + -thickness / 2 + 0.001, 0])
    arm(length, arm_thickness, clamp_width);

    color("blue")
    translate([0, length + -thickness / 2 + 0.001, gap + arm_thickness])
    arm(length, arm_thickness, clamp_width);
}

final_base_height = base_height - clamp_arm_thickness;

union() {
base(base_width, final_base_height, base_depth);
translate([0, base_depth / 2 - clamp_thickness / 2, final_base_height / 2 - 0.001])
clamp(clamp_length, clamp_thickness, clamp_arm_thickness, clamp_width, clamp_gap);
}