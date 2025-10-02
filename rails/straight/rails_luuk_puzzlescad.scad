module straight_track(
    gauge=20, rail_height=5, rail_width=3, tie_spacing=15, track_length=100,
    base_thickness=2, base_margin=4, base_extra_width=20,
    tab_w=2.5, tab_depth=6, head_r=3.5, head_offset=2, // adjusted head_offset
    peg_inset=1.5, rail_extension=2, $fn=48
) {
    rail_offset = gauge / 2;
    base_width = gauge + base_extra_width;

    // X positions for connectors placed close to the rails
    x1 = -rail_offset + (rail_width/2) + peg_inset;
    x2 =  rail_offset - (rail_width/2) - peg_inset;

    union() {
        // Base plate with rear sockets carved in
        difference() {
            translate([-base_width/2, -base_margin, -base_thickness])
                cube([base_width, track_length + 2*base_margin, base_thickness]);

            // Rear locking sockets (subtractive)
            for (xpos = [x1, x2]) {
                translate([xpos, -base_margin, -base_thickness]) {
                    // Rectangular slot
                    translate([-tab_w/2, 0, 0])
                        cube([tab_w, tab_depth, base_thickness]);

                    // Circular recess behind slot
                    translate([0, tab_depth + head_offset, 0])
                        cylinder(h=base_thickness, r=head_r + 0.2, $fn=$fn); // tolerance added
                }
            }
        }

        // Front locking tabs (additive)
        for (xpos = [x1, x2]) {
            translate([xpos, track_length + base_margin, -base_thickness]) {
                // Rectangular tab
                translate([-tab_w/2, 0, 0])
                    cube([tab_w, tab_depth + head_offset, base_thickness]);

                // Circular head
                translate([0, tab_depth + head_offset, 0])
                    cylinder(h=base_thickness, r=head_r - 0.1, $fn=$fn); // slightly smaller
            }
        }

        // Left rail with extension
        translate([-rail_offset, 0, 0])
            cube([rail_width, track_length + rail_extension, rail_height]);

        // Right rail with extension
        translate([rail_offset - rail_width, 0, 0])
            cube([rail_width, track_length + rail_extension, rail_height]);

        // Sleepers
        for (i = [0 : tie_spacing : track_length]) {
            translate([-gauge/2 - 5, i, -1])
                cube([gauge + 10, 3, 2]);
        }
    }
}

// Render the track
straight_track();
