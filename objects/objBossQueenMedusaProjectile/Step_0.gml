if (mx_game_is_paused_or_time_stopped(true)) {
	return;
}

// actions that are independent of current AI behaviour
mx_col_step_projectiles();

if (2 <= i_frames) {
	return;
}

if (is_falling) {
	if (yspeed < fallspeed) {
		yspeed += yspeed_accel;
	}
	
	if (round(mx_time_seconds(1)) == ++falling_timer) {
		mx_audio_play_sfx(sndSimonPound);
	}
} else {
	image_yscale = -1;
	
	// go straight up
	yspeed -= 0.2;
	xspeed = 0;
	
	// until it goes out of bounds
	var current_viewport = mx_gfx_get_viewport();
	
	if (y < current_viewport.top - 16) {
		is_falling = true;
		
		// fall on Simon
		x = parPlayer.x;
		
		image_yscale = 1;
	}
}