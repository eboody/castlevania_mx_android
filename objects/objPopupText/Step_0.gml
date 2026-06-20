if (mx_game_is_paused()) {
	return;
}

/// @desc slow down ascent, cull
vspeed *= 0.9;

if (0 <= vspeed) {
	instance_destroy();
}