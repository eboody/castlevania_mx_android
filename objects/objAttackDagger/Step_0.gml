if (mx_game_is_paused()) {
	paused_hspeed = 0 == paused_hspeed ? hspeed : paused_hspeed;
	
	hspeed = 0;
	
	return;
}

if (mx_game_is_exit_orb_freeze()) {
	return;
}

/// @desc pause or stop?
if (0 == hspeed) {
	hspeed = paused_hspeed;
	
	paused_hspeed = 0;
}