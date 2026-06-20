// after Queen Medusa, bosses are no longer affected
// by the stopwatch only their projectiles
if (mx_game_is_paused()) {
	return;
}

// actions that are independent of current AI behaviour
mx_col_step_actor(true);

if (2 <= i_frames || (igor_is_invincible && 0 < --stun_timer)) {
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
	image_speed = 1;
	
	// wake up when Simon is near
	if (eyesight > abs(x - parPlayer.x)) {
		if (idle_duration <= ++ai_counter) {
			mx_ai_next();
		}
	}
		
	// only act out a single behaviour per frame
	return;
}

if (MX_AI.JUMP == ai_now) {
	image_speed = 0;
	
	if (mx_col_on_ground_simple()) {
		// jump once
		if (1 == ++ai_counter) {
			mx_audio_play_sfx(sndDrip);
			
			image_index = 1;
			
			// face the player
			image_xscale = parPlayer.x < x ? -1 : 1;
		
			// only do a high jump if Simon is above
			if (first_jump || (parPlayer.y + 16) < y) {
				yspeed = -2 - random_range(1, 2);
			
				first_jump = false;
			} else {
				yspeed = -2;
			}
		
			// hop
			xspeed = -image_xscale + random(image_xscale * 4);
		} else {
			// after landing, do something else
			image_index = 0;
			
			xspeed = 0;
			
			if (mx_time_seconds(0.35) < ai_counter) {
				mx_ai_next();
			}
		}
	}
	
	// only act out a single behaviour per frame
	return;
}

// just in case, we should never reach this but
// if we have any undefined behaviour advance to the next one
mx_ai_next();