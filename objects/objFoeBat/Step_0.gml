if (mx_game_is_paused_or_time_stopped(false, true)) {
	return;
}

// actions that are independent of current AI behaviour
mx_col_step_actor(false);

if (2 <= i_frames) {
	return;
}

if (is_waiting) {
	sprite_index = sprBatPerch;
	
	// start waking up when Simon gets near
	if (eyesight > abs(parPlayer.x - x) && eyesight > abs(parPlayer.y - y)) {
		++wait_timer;
		
		if (mx_time_seconds(1) <= wait_timer) {
			is_waiting = false;
		}
	}
} else {
	sprite_index = sprBat;
	
	// face the player (but not on a dime)
	image_xscale = parPlayer.x < x - 32 ? -1 : 1;
	
	// accelerate up to top speed
	if (1 == image_xscale && move_maxspeed > xspeed) {
		xspeed += move_speed;
	}
	
	if (-1 == image_xscale && -move_maxspeed < xspeed) {
		xspeed += -move_speed;
	}
	
	// fly towards Simon
	if (parPlayer.y > y && move_maxspeed > yspeed) {
		yspeed += move_speed;
	}
			
	if (parPlayer.y < y && -move_maxspeed < yspeed) {
		yspeed -= move_speed;
	}
	
	// pull up when it hits the ground
	if (mx_col_on_ground()) {
		// but make sure we fit through 1 block high holes
		if (!place_meeting(x, y - 1, parSolid)) {
			y -= 1;
		}
		
		yspeed *= -1;
	}
}