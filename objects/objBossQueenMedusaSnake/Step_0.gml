if (mx_game_is_paused_or_time_stopped(true)) {
	return;
}

// actions that are independent of current AI behaviour
mx_col_step_actor(false);

if (2 <= i_frames) {
	return;
}

if (is_ready) {
	image_speed = 1;
	
	// move in the direction of Simon
	if (1 == image_xscale && xspeed < walkspeed && mx_col_on_ground_simple()) {
		xspeed += 0.2;
	}
	
	if (-1 == image_xscale && xspeed > -walkspeed && mx_col_on_ground_simple()) {
		xspeed -= 0.2;
	}

	// hit an obstacle?
	if (
		(mx_col_on_ground_simple() && !place_meeting(x + (image_xscale * 4), y + 9, parSolid)) ||
		(place_meeting(x + image_xscale, y, parSolid) && place_meeting(x + image_xscale, y - 1, parSolid))
	) {
		xspeed = 0;
		
		// reverse course
		image_xscale *= -1;
	}
} else {
	image_speed = 0;
	
	// face the player
	image_xscale = parPlayer.x < x ? -1 : 1;
	
	// jump up
	yspeed = -3;
	
	mx_audio_play_sfx(sndLaurel);
	
	is_ready = true;
}