if (mx_game_is_paused_or_time_stopped(true, true)) {
	return;
}

// actions that are independent of current AI behaviour
mx_col_step_projectiles();

if (2 <= i_frames) {
	return;
}

// for enemies that CAN be turned, add specific behaviour here
if (turn_undead) {
	// run in the "opposite direction" which
	// means running in the same facing
	xspeed = parPlayer.image_xscale;

	// appear phased-out
	sprite_index = sprGhostHide;
	
	// always facing where it is moving towards
	image_xscale = 0 > xspeed ? -1 : 1;

	// only act out a single behaviour per frame
	return;
}

// face the player
image_xscale = parPlayer.x < x ? -1 : 1;

if (is_waiting) {
	sprite_index = sprGhostHide;
	
	// slow down
	xspeed *= 0.9;
	yspeed *= 0.9;
	
	// attack once the player moves close
	if (abs(parPlayer.x - x) < eyesight && abs(parPlayer.y - y) < eyesight) {
		if (wait_duration <= ++move_timer) {
			is_waiting = false;
			move_timer = 0;
		
			mx_audio_play_sfx(sndBossRoar0);
		}
	}
} else {
	sprite_index = sprGhost;
	
	// accelerate towards player
	if (1 == image_xscale && move_maxspeed > xspeed) {
		xspeed += move_speed;
	} else {
		if (-1 == image_xscale && -move_maxspeed < xspeed) {
			xspeed -= move_speed;
		}
	}

	if (parPlayer.y > y && move_maxspeed > yspeed) {
		yspeed += move_speed;
	} else {
		if (parPlayer.y < y && -move_maxspeed < yspeed) {
			yspeed -= move_speed;
		}
	}
			
	// go back to hiding if the player moves away long enough
	if (abs(parPlayer.x - x) > eyesight || abs(parPlayer.y - y) > eyesight) {
		if (move_duration <= ++move_timer) {
			is_waiting = true;
			move_timer = 0;
		}
	}
}