$fn = 64;

keyboard_thickness = 1.75;

keyboard_up_angle = 10;
keyboard_down_angle = 5;

phone_thickness = 2;

arms_distance = 5;
arms_height = 0.5;
arms_thickness = 1.5;
arms_upper_length = 2;
arms_lower_length = 3.5;

upper_keyboard_support_lenght = 5;
lower_keyboard_support_length = 10;

phone_angle = 30;
phone_back_length = 4.5;
phone_front_length = 0.8;
phone_front_wall_thickness = 0.5;
phone_back_wall_thickness = 1;

cable_thickness = 0.25;
cable_plug_thickness = 1.5;

body_thickness = phone_thickness + phone_front_wall_thickness + phone_back_wall_thickness;

module rotate_about(a, p) {
  translate(p) rotate(a) translate(-p) children();
}

module shear_about(angle, p) {
  translate(p)
    multmatrix(
      [
        [1, 0, 0, 0],
        [0, 1, 0, 0],
        [-tan(angle), 0, 1, 0],
        [0, 0, 0, 1],
      ]
    )
      translate(-p)
        children();
}

module shear_about_vertical(angle, p) {
  translate(p)
    multmatrix(
      [
        [1, 0, tan(angle), 0],
        [0, 1, 0, 0],
        [0, 0, 1, 0],
        [0, 0, 0, 1],
      ]
    )
      translate(-p)
        children();
}

module body() {
  cube(
    [
      body_thickness,
      arms_distance + arms_thickness,
      keyboard_thickness + arms_height * 2,
    ],
    center=true
  );
}

module arm(length) {
  cube([length, arms_thickness, arms_height], center=true);
}

module phone_front_wall() {
  cube([phone_front_wall_thickness, arms_distance + arms_thickness, phone_front_length], center=true);
}

module phone_back_wall() {
  cube([phone_back_wall_thickness, arms_distance + arms_thickness, phone_back_length], center=true);
}

module cable_hole() {
  translate([body_thickness / 2 * 0.33, 0, keyboard_thickness / 2 + arms_height - cable_thickness])
    rotate([90, 0, 0])
      union() {
        translate([0, (cable_thickness + 0.001) / 2, 0])
          cube([cable_thickness * 2, cable_thickness + 0.001, arms_distance + arms_thickness + 2], center=true);
        color("red")
          cylinder(h=arms_distance + arms_thickness + 2, r=cable_thickness, center=true);
      }
}

module cable_entrance() {
  height = (keyboard_thickness / 2 + arms_height) * 2 + 0.01;
  length = body_thickness / 2 + body_thickness / 2 * 0.33;
  translate([-length / 2 + body_thickness / 2 * 0.33 + 0.02, 0, 0])
  cube([length + 0.5, cable_plug_thickness, height], center=true);
}

difference() {
  union() {
    body();

    // TOP RIGHT ARM
    translate(
      [
        arms_upper_length / 2 + body_thickness / 2 - 0.001,
        arms_distance / 2,
        keyboard_thickness / 2 + arms_height / 2,
      ]
    )
      shear_about(angle=keyboard_up_angle, p=[-arms_upper_length / 2, 0, 0])
        arm(arms_upper_length);

    // TOP LEFT ARM
    translate(
      [
        arms_upper_length / 2 + body_thickness / 2 - 0.001,
        -arms_distance / 2,
        keyboard_thickness / 2 + arms_height / 2,
      ]
    )
      shear_about(angle=keyboard_up_angle, p=[-arms_upper_length / 2, 0, 0])
        arm(arms_upper_length);

    // BOTTOM RIGHT ARM
    translate(
      [
        arms_lower_length / 2 + body_thickness / 2 - 0.001,
        arms_distance / 2,
        -(keyboard_thickness / 2 + arms_height / 2),
      ]
    )
      shear_about(angle=keyboard_down_angle, p=[-arms_lower_length / 2, 0, 0])
        arm(arms_lower_length);

    // BOTTOM LEFT ARM
    translate(
      [
        arms_lower_length / 2 + body_thickness / 2 - 0.001,
        -arms_distance / 2,
        -(keyboard_thickness / 2 + arms_height / 2),
      ]
    )
      shear_about(angle=keyboard_down_angle, p=[-arms_lower_length / 2, 0, 0])
        arm(arms_lower_length);

    translate([body_thickness / 2 - phone_front_wall_thickness / 2, 0, keyboard_thickness / 2 + arms_height + phone_front_length / 2 - 0.001])
      shear_about_vertical(-phone_angle, [0, 0, -phone_front_length / 2])
        phone_front_wall();

    translate([-body_thickness / 2 + phone_back_wall_thickness / 2, 0, keyboard_thickness / 2 + arms_height + phone_back_length / 2 - 0.001])
      shear_about_vertical(-phone_angle, [0, 0, -phone_back_length / 2])
        phone_back_wall();
  }

  translate([-sqrt(2) * 10 / 4 - 0.88, 0, -sqrt(2) * 10 / 4])
    rotate([0, 55, 0])
      cube([10, 10, 10], center=true);

  cable_hole();

  color("blue")
  shear_about_vertical(-phone_angle, [0, 0, 1])
  cable_entrance();
}
