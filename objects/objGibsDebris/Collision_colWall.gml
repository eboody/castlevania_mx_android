/// @desc come to rest
if (impacted_surface) {
	return;
}

impacted_surface = true;

// whether it hits a vertical or horizontal surface
// stop moving sideways
hspeed = 0;

// determine if it hit a vertical or horizontal surface
// in the rare case it hits both on the same frame assume vertical
// if any of the sides are free it hit a vertical surface
if (!place_meeting(x - 1, y, colWall) || !place_meeting(x + 1, y, colWall)) {
	// nothing
} else {
	// stop moving vertically
	vspeed = 0;
	fall_speed = 0;
}