/// @desc bounce up (twice)
if (!state_flying) {
	return;
}

if (0 <= --bounce_floor_times) {
	// bounce upwards but lower and lower
	yspeed = -yspeed * 0.75;
	
	// slow down momentum
	xspeed *= 0.9;
} else {
	// come to a rest
	y = 188;
	
	xspeed = 0;
	yspeed = 0;
	
	if (state_flying) {
		state_flying = false;
		state_floor = true;
	}
}