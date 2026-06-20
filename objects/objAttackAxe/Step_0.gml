if (mx_game_is_paused()) {
	paused_hspeed = 0 == paused_hspeed ? hspeed : paused_hspeed;
	paused_vspeed = 0 == paused_vspeed ? vspeed : paused_vspeed;
	
	hspeed = 0;
	vspeed = 0;
	
	return;
}

if (mx_game_is_exit_orb_freeze()) {
	return;
}

if (0 == hspeed) {
	hspeed = paused_hspeed;
	
	paused_hspeed = 0;
}

if (0 == vspeed) {
	vspeed = paused_vspeed;
	
	paused_vspeed = 0;
}

/// @desc falls slightly
vspeed += 0.25;