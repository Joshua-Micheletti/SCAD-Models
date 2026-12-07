v_pole_height = 170;
v_pole_radius = 6;
h_pole_length = 150;
h_pole_radius = 6;
b_width = 50;
b_length = 150;
b_height = 10;
b_depth = 5;
wall_width = 10;

$fn = 64;

difference() {
    union() {
        translate([0, 0, v_pole_height / 2])
        cylinder(h=v_pole_height, r=v_pole_radius, center=true);

        translate([0, 0, v_pole_height])
        rotate([90, 0, 0])
        cylinder(h=h_pole_length, r=h_pole_radius, center=true);


        difference() {
            linear_extrude(b_height)
            square([b_width, b_length], center=true);

            translate([0, 0, b_height - b_depth])
            linear_extrude(b_depth + 0.1)
            square([b_width - wall_width, b_length - wall_width], center=true);
        }

        translate([0, 20, v_pole_height - 20])
        rotate([-45, 0, 0])
        cylinder(h=50, r=min(v_pole_radius, h_pole_radius) - 2, center=true);

        translate([0, -20, v_pole_height - 20])
        rotate([45, 0, 0])
        cylinder(h=50, r=min(v_pole_radius, h_pole_radius) - 2, center=true);

        translate([0, 20, 15])
        rotate([45, 0, 0])
        cylinder(h=50, r=min(v_pole_radius, h_pole_radius) - 2, center=true);

        translate([0, -20, 15])
        rotate([-45, 0, 0])
        cylinder(h=50, r=min(v_pole_radius, h_pole_radius) - 2, center=true);
    }

    translate([0, 0, -5])
    cube([100, 100, 10], center=true);
}

