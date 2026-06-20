if (mx_game_is_paused_or_time_stopped()) {
	return;
}

// actions that are independent of current AI behaviour
// making them stair-ware fixes occasionally getting stuck
//mx_col_step_actor(false);
mx_col_step_actor(true);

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

// face where it's going
image_xscale = 0 < xspeed ? 1 : -1;
	
// perform the current AI behaviour
// wait until Simon gets near
if (MX_AI.IDLE == ai_now) {
	sprite_index = sprBlackLeopard;
	image_speed = 1;
	
	// slow down
	xspeed *= 0.9;
	
	// face the player
	image_xscale = parPlayer.x < x ? -1 : 1;
	
	// wake up when Simon is near
	if (eyesight > abs(x - parPlayer.x)) {
		if (idle_duration <= ++ai_counter) {
			mx_ai_next();
		}
	}
		
	// only act out a single behaviour per frame
	return;
}

if (MX_AI.MOVE == ai_now) {
	// we can be running on the floor
	// or falling from previous jump
	if (mx_col_on_ground()) {
		sprite_index = sprBlackLeopardMove;
		image_speed = 1;
		
		// reverse course
		if (parPlayer.x < x && xspeed > -move_speed) {
			xspeed -= 0.1;
		}
		
		if (parPlayer.x > x && xspeed < move_speed) {
			xspeed += 0.1;
		}
	} else {
		sprite_index = sprBlackLeopardMove;
		image_speed = 0;
		image_index = 0;
	}
	
	// this would only be needed when mx_col_on_ground()
	// but just in case it goes out of bounds (somehow)
	if (move_duration <= ++ai_counter) {
		mx_ai_next();
	}
		
	// only act out a single behaviour per frame
	return;
}

if (MX_AI.JUMP == ai_now) {
	if (mx_col_on_ground()) {
		// spring upwards
		yspeed = -3.25;
		
		// falling is handled by MOVE
		mx_ai_next();
	}
		
	// only act out a single behaviour per frame
	return;
}

// just in case, we should never reach this but
// if we have any undefined behaviour advance to the next one
mx_ai_next();