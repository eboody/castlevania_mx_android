/// @desc shaking
if (1 != collapse_stage && 2 != collapse_stage) {
	// reset in case the last shake left it hanging
	x = xstart;
	
	return;
}

++shake_counter;

// only every 10% of frames
if (0 == shake_counter % 6) {
	x += 2;
} else {
	x = xstart;
}