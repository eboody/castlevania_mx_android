if (mx_game_is_paused_or_time_stopped()) {
	return;
}

// actions that are independent of current AI behaviour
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

// perform the current AI behaviour
if (MX_AI.IDLE == ai_now) {
	sprite_index = sprFoeKnightDark;
	image_speed = 1;
	mask_index = foe_mask_index_default; // reset to normal collision mask

	if (1 == image_xscale && walkspeed > xspeed) {
		xspeed += move_accel;
	}
	if (-1 == image_xscale && -walkspeed < xspeed) {
		xspeed -= move_accel;
	}

	// patrol left & right along a floor
	if ((mx_col_on_ground() && !place_meeting(x + (image_xscale * 4), y + 9, parSolid)) ||
		(place_meeting(x + image_xscale, y, parSolid) && place_meeting(x + image_xscale, y - 1, parSolid))
	) {
		// reverse direction
		image_xscale *= -1;
		
		xspeed = 0;
	}

	if (foe_is_in_view && abs(x - parPlayer.x) < eyesight && 32 > abs(parPlayer.y - y)) {
		mx_ai_next();
	}

	// only act out a single behaviour per frame
	return;
}

if (MX_AI.JUMP == ai_now) {
	sprite_index = sprFoeKnightDark;
	image_speed = 2;
	mask_index = foe_mask_index_default; // reset to normal collision mask

	// face the player
	image_xscale = parPlayer.x < x ? -1 : 1;

	xspeed = 0;

	// jump up and yell
	if (1 == ++ai_counter) {
		mx_audio_play_sfx(sndDrip);
		
		yspeed = -2;
	}

	// after a little while, give chase
	if (mx_col_on_ground() && 30 < ai_counter) {
		mx_ai_next();
	}

	// only act out a single behaviour per frame
	return;
}

if (MX_AI.CHARGE == ai_now) {
	sprite_index = sprFoeKnightDarkCharge;
	image_speed = 1;
	mask_index = foe_mask_index_default; // reset to normal collision mask

	if (1 == image_xscale && (walkspeed * 2) > xspeed) {
		xspeed += move_accel;
	}
	
	if (-1 == image_xscale && (-walkspeed * 2) < xspeed) {
		xspeed -= move_accel;
	}
	
	// patrol left & right along a floor
	if ((mx_col_on_ground() && !place_meeting(x + (image_xscale * 4), y + 9, parSolid)) ||
		(place_meeting(x + image_xscale, y, parSolid) && place_meeting(x + image_xscale, y - 1, parSolid))
	) {
		xspeed = 0;
		
		mx_ai_next();
	}
	
	// custom collision mask for attack / defence
	mask_index = sprite_index;

	// only act out a single behaviour per frame
	return;
}

if (MX_AI.MOVE == ai_now) {
	sprite_index = sprFoeKnightDarkCharge;
	image_speed = 1;
	mask_index = foe_mask_index_default; // reset to normal collision mask

	// step away from Simon
	if (-1 == image_xscale && walkspeed > xspeed) {
		xspeed += move_accel;
	}
	
	if (1 == image_xscale && -walkspeed < xspeed) {
		xspeed -= move_accel;
	}

	// stop immediately on first frame
	// or any obstacle thereafter
	if (
		1 == ++ai_counter || 
		(mx_col_on_ground() && !place_meeting(x - (image_xscale * 4), y + 9, parSolid))
	) {
		xspeed = 0;
	}

	// after some time, do something else
	if (move_duration < ai_counter) {
		mx_ai_next();
	}
	
	// custom collision mask for attack / defence
	mask_index = sprite_index;

	// only act out a single behaviour per frame
	return;
}

// just in case, we should never reach this but
// if we have any undefined behaviour advance to the next one
mx_ai_next();