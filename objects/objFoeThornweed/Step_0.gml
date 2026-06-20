if (mx_game_is_paused_or_time_stopped(true, true)) {
	return;
}

// actions that are independent of current AI behaviour
if (2 <= i_frames) {
	return;
}

//// for enemies that CAN be turned, add specific behaviour here
//if (turn_undead) {
//	// this block never calls mx_ai_next()
//	//...
//	
//	// only act out a single behaviour per frame
//	return;
//}

// perform the current AI behaviour
// wait until Simon gets near
if (MX_AI.IDLE == ai_now) {
	sprite_index = sprThornweedHide;
	
	// manually reverse animation
	image_speed = 0;
	
	if (1 == ++ai_counter) {
		image_index = 2;
	}
	
	if (round(idle_duration / 2) == ai_counter) {
		image_index = 1;
	}
	
	if (idle_duration <= ai_counter) {
		image_index = 0;
	}
	
	// wake up when Simon is near
	if (eyesight > abs(parPlayer.x - x) && 32 > abs(parPlayer.y - y)) {
		mx_ai_next();
	}
		
	// only act out a single behaviour per frame
	return;
}

if (MX_AI.JUMP == ai_now) {
	sprite_index = sprThornweedHide;
	image_speed = 1;
	
	if (1 == ++ai_counter) {
		image_index = 0;
	}
	
	// when animation finishes, do something else
	if (image_index >= ( sprite_get_number(sprite_index) - 1 )) {
		// stay on the last animation frame
		image_index = ( sprite_get_number(sprite_index) - 1 );
		
		if (jump_duration < ai_counter) {
			mx_ai_next();
		}
	}
	
	// only act out a single behaviour per frame
	return;
}

if (MX_AI.MOVE == ai_now) {
	sprite_index = sprThornweed;
	image_speed = 1;
	
	// will idle once Simon get's far away
	if (abs(parPlayer.x - x) > eyesight) {
		mx_ai_next();
	}
	
	// only act out a single behaviour per frame
	return;
}

// just in case, we should never reach this but
// if we have any undefined behaviour advance to the next one
mx_ai_next();