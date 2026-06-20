if (mx_game_is_paused()) {
	paused_hspeed = 0 == paused_hspeed ? hspeed : paused_hspeed;
	paused_speed = 0 == paused_speed ? image_speed : paused_speed;
	
	hspeed = 0;
	image_speed = 0;
	
	return;
}

if (mx_game_is_exit_orb_freeze()) {
	return;
}

if (0 == hspeed) {
	hspeed = paused_hspeed;
	
	paused_hspeed = 0;
}

if (0 == image_speed) {
	image_speed = paused_speed;
	
	paused_speed = 0;
}

// @desc slow down (movement & animation)
hspeed += 0.15 * - image_xscale;

// fake slow down rotation, it's about to turn back
image_speed = 4 / (1 + abs(hspeed));