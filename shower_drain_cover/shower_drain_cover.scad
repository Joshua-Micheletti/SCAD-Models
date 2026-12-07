$fn = 64;

// Circle center
cx = 0;
cy = 0;

// Circle radius
r = 4;

// Number of points
n = 11;

// Starting angle
start_angle = 0;

// Coordinates of point i
function point(i) = [
    cx + (4 - 1.75) * cos(start_angle + 360 * i / n),
    cy + (4 - 1.75) * sin(start_angle + 360 * i / n)
];

// 11
// 1.7
// 0.3
difference() {
linear_extrude(height = 0.4, center=false, convexity=-10) 
circle(r=r);

translate([0.2, 0, -10 + 0.3])
difference() {
sphere(r=10, center=true);
translate([-100 / 2, 0, 0])
cube([100, 100, 100], center = true);
}

translate([-0.2, 0, -10 + 0.3])
difference() {
sphere(r=10, center=true);
translate([100 / 2, 0, 0])
cube([100, 100, 100], center = true);
}
}


height = 0.5;

for (i = [0 : n-1]) {
    coords = point(i);

    minkowski() {
        translate([coords[0], coords[1], 0.4 + (height - 0.1) / 2])
        cylinder(h = height - 0.1, r = 0.25 - 0.1, center=true);
        sphere(0.1);
    }

    echo(point(i));
}



