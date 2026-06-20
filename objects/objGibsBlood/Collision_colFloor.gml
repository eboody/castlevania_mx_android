/// @desc splatt
if (impacted_surface) {
	return;
}

// determine if hit the top of the floor
if (!place_meeting(x, y - 1, colFloor)) {
	impacted_surface = true;
	
	// go splatt (2px high)
	image_yscale = 0.25;
	
	// place right next to horizontal surface
	y += 2;
	
	// stop moving
	hspeed = 0;
	vspeed = 0;
	fall_speed = 0;
}