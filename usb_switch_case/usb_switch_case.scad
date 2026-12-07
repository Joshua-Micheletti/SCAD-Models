module_length = 5.8;
module_width = 5.2;
module_height = 1.5;
base_thickness = 0.2;
wall_thickness = 0.2;
cable_radius = 0.2;
front_wall_length = 1.5;
back_wall_length = 0.5;

$fn = 100;

module base(x, y, z) {
  translate([0, 0, z / 2])
    cube([x, y, z], center=true);
}

module side_wall(x, y, z) {
  translate([0, 0, z / 2])
    cube([x, y, z], center=true);
}

module cable_hole(r, l) {
  translate([0, 0, r])
    rotate([90, 0, 0])
      union() {
        cylinder(h=l, r=r, center=true);
        translate([0, r*10, 0])
        cube([r*2, r*20, l], center=true);
      }
}

base(module_length * 2 + wall_thickness * 4 + cable_radius * 2, module_width + wall_thickness * 2, base_thickness);

// outer left wall
color("red")
  translate([-wall_thickness / 2 - wall_thickness - cable_radius - module_length, 0, base_thickness - 0.001])
    side_wall(wall_thickness, module_width + wall_thickness * 2, module_height);

// outer right wall
color("red")
  translate([+wall_thickness / 2 + wall_thickness + cable_radius + module_length, 0, base_thickness - 0.001])
    side_wall(wall_thickness, module_width + wall_thickness * 2, module_height);

// inner left wall
color("red")
  translate([-wall_thickness / 2 - cable_radius, 0, base_thickness - 0.001])
    side_wall(wall_thickness, module_width + wall_thickness * 2, module_height);

// inner right wall
color("red")
  translate([+wall_thickness / 2 + cable_radius, 0, base_thickness - 0.001])
    side_wall(wall_thickness, module_width + wall_thickness * 2, module_height);

// wall between the 2 modules
difference() {
  translate([0, 0, base_thickness - 0.001])
    side_wall(cable_radius * 2, module_width + wall_thickness * 2, module_height);


    translate([0, 0, base_thickness])
      cable_hole(cable_radius, module_width + wall_thickness * 2 + 0.2);
}

// front walls
color("blue")
translate([front_wall_length / 2 + cable_radius + wall_thickness, module_width / 2 + wall_thickness / 2, base_thickness - 0.001])
  side_wall(front_wall_length, wall_thickness, module_height);

color("blue")
translate([front_wall_length / 2 + cable_radius + wall_thickness + module_length - front_wall_length, module_width / 2 + wall_thickness / 2, base_thickness - 0.001])
  side_wall(front_wall_length, wall_thickness, module_height);

color("blue")
translate([-(front_wall_length / 2 + cable_radius + wall_thickness), module_width / 2 + wall_thickness / 2, base_thickness - 0.001])
  side_wall(front_wall_length, wall_thickness, module_height);

color("blue")
translate([-(front_wall_length / 2 + cable_radius + wall_thickness + module_length - front_wall_length), module_width / 2 + wall_thickness / 2, base_thickness - 0.001])
  side_wall(front_wall_length, wall_thickness, module_height);


// back walls
color("orange")
translate([back_wall_length / 2 + cable_radius + wall_thickness, -(module_width / 2 + wall_thickness / 2), base_thickness - 0.001])
  side_wall(back_wall_length, wall_thickness, module_height);

color("orange")
translate([back_wall_length / 2 + cable_radius + wall_thickness + module_length - back_wall_length, -(module_width / 2 + wall_thickness / 2), base_thickness - 0.001])
  side_wall(back_wall_length, wall_thickness, module_height);

color("orange")
translate([-(back_wall_length / 2 + cable_radius + wall_thickness), -(module_width / 2 + wall_thickness / 2), base_thickness - 0.001])
  side_wall(back_wall_length, wall_thickness, module_height);

color("orange")
translate([-(back_wall_length / 2 + cable_radius + wall_thickness + module_length - back_wall_length), -(module_width / 2 + wall_thickness / 2), base_thickness - 0.001])
  side_wall(back_wall_length, wall_thickness, module_height);
