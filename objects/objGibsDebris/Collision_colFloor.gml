/// @desc come to rest
if (impacted_surface) {
	return;
}

// determine if hit the top of the floor
if (!place_meeting(x, y - 1, colFloor)) {
	impacted_surface = true;
	
	// stop moving
	hspeed = 0;
	vspeed = 0;
	fall_speed = 0;
}