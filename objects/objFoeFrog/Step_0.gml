if (mx_game_is_paused_or_time_stopped()) {
	return;
}

// actions that are independent of current AI behaviour
mx_col_step_actor(false);

if (2 <= i_frames) {
	return;
}

// make it smaller when not jumping
// we can't sync image_yscale otherwise
// it will clip into the level and not jump
if (MX_AI.JUMP == ai_now) {
	if (0 < image_xscale) {
		image_xscale = 0.95;
	} else {
		image_xscale = -0.95;
	}
} else {
	if (0 < image_xscale) {
		image_xscale = 0.75;
	} else {
		image_xscale = -0.75;
	}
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
if (MX_AI.IDLE == ai_now) {
	sprite_index = sprFrog;
	image_speed = 0;
	
	// stop
	xspeed = 0;

	if (idle_delay > ++ai_counter) {
		image_index = 0;
	} else {
		image_index = 1;
		
		// face the player (but not on a dime)
		image_xscale = parPlayer.x < x - 32 ? -1 : 1;
	}

	if (foe_is_in_view && idle_duration < ai_counter && eyesight > abs(parPlayer.x - x)) {
		mx_ai_next();
	}

	// only act out a single behaviour per frame
	return;
}

if (MX_AI.JUMP == ai_now) {
	sprite_index = sprFrogJump;
	image_speed = 0;

	if (1 == ++ai_counter) {
		mx_audio_play_sfx(sndDrip);

		// face the player (but not on a dime)
		image_xscale = parPlayer.x < x - 32 ? -1 : 1;

		// jump high enough for Simon to move under
		xspeed = image_xscale * jump_xspeed;
		yspeed = jump_yspeed;
	}

	// animate going up and down
	image_index = 0 > yspeed ? 0 : 1;

	// prevent immediate re-trigger after landing
	if (5 < ai_counter && mx_col_on_ground()) {
		// stop
		xspeed = 0;
		
		mx_ai_next();
	}

	// only act out a single behaviour per frame
	return;
}

if (MX_AI.ATTACK == ai_now) {
	sprite_index = sprFrogTongue;
	image_speed = 1;
	
	// stop, it's hammer time!
	xspeed = 0;
	
	// face the player (but not on a dime)
	image_xscale = parPlayer.x < x - 32 ? -1 : 1;

	if (1 == ++ai_counter) {
		image_index = 0;
		
		mx_audio_play_sfx(sndWeaponKnife);
	}

	// perform animation only once, then do something else
	if ((sprite_get_number(sprite_index) - 1) <= image_index) {
		mx_ai_next();
	}

	// only act out a single behaviour per frame
	return;
}

// just in case, we should never reach this but
// if we have any undefined behaviour advance to the next one
mx_ai_next();