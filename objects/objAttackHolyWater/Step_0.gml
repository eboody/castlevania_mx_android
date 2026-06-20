if (mx_game_is_paused()) {
	return;
}

if (mx_game_is_exit_orb_freeze()) {
	return;
}

/// @desc falls, smashes to ground
vspeed += 0.3;

// explode on impact with the ground
if (1 < vspeed) {
	// because the flask moves faster than 1px / frame
	// we have to use vspeed checking instead of the usual
	if (
		place_meeting(x, y + vspeed, parSolid)
		|| place_meeting(x, y + vspeed, colPlat)
		|| place_meeting(x, y + vspeed, colFloor)
	) {
		instance_destroy();
	}
}