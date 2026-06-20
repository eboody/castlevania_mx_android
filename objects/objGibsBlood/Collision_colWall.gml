/// @desc splatt
if (impacted_surface) {
	return;
}

// determine if hit a vertical or horizontal surface
// in the rare case it hits both on the same frame assume vertical
// if any of the sides are free it hit a vertical surface
if (!place_meeting(x - 1, y, colWall) || !place_meeting(x + 1, y, colWall)) {
	impacted_surface = true;

	// go splatt (2px across)
	image_xscale = 0.25;
	
	// place right next to vertical surface
	// now we have to see if it impacted from the left or from the right
	if (!place_meeting(x - 1, y, colWall)) {
		x -= 2;
	} else {
		x += 2;
	}
} else {
	impacted_surface = true;
	
	// go splatt (2px high)
	image_yscale = 0.25;
	
	// place right next to horizontal surface
	// now we have to see if it impacted from the left or from the right
	if (!place_meeting(x, y - 1, colWall)) {
		y += 2;
	} else {
		y -= 2;
	}
}

if (impacted_surface) {
	// stop moving
	hspeed = 0;
	vspeed = 0;
	fall_speed = 0;
}