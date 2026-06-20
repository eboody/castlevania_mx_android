if (mx_game_is_paused_or_time_stopped()) {
	return;
}

// actions that are independent of current AI behaviour
mx_col_step_actor(true);

if (2 <= i_frames) {
	return;
}

// ignore very small speeds
if (0.1 > abs(xspeed)) {
	xspeed = 0;
}

// always facing where it is moving towards
image_xscale = 0 > xspeed ? -1 : 1;

// for enemies that CAN be turned, add specific behaviour here
if (turn_undead) {
	// run in the "opposite direction" which
	// means running in the same facing
	xspeed = parPlayer.image_xscale;

	sprite_index = sCharge;
	image_speed = 1;

	// only act out a single behaviour per frame
	return;
}

// perform the current AI behaviour
if (MX_AI.IDLE == ai_now) {
	// slow down
	xspeed *= 0.8;

	if (eyesight < abs(x - parPlayer.x)) {
		sprite_index = sGoo;
		goo_timer = 0;
		
		// if it moves out of range of Simon, will keep idling
		ai_counter = 0;
	} else {
		if (goo_duration > ++goo_timer) {
			sprite_index = sGoo;
		} else {
			sprite_index = sSpawn;

			if (1 == ++ai_counter) {
				image_index = 0;
			}
		}
	}

	// OnAnimationEnd() will perform the mx_ai_next() call
	image_speed = 1;

	// only act out a single behaviour per frame
	return;
}

if (MX_AI.MOVE == ai_now) {
	sprite_index = sWalk;
	image_speed = 1;

	if (x > parPlayer.x && -turn_instance < xspeed) {
		xspeed -= move_accel;
	}
	if (x < parPlayer.x && turn_instance > xspeed) {
		xspeed += move_accel;
	}

	// after seeing Simon for a couple of seconds, CHAAAAARGE!
	if (eyesight > abs(x - parPlayer.x)) {
		if (move_duration < ++ai_counter) {
			mx_ai_next();
		}
	}

	// only act out a single behaviour per frame
	return;
}

if (MX_AI.CHARGE == ai_now) {
	sprite_index = sCharge;
	image_speed = 1;

	// accelerate
	if (charge_maxspeed > abs(xspeed)) {
		xspeed += 0.1 * image_xscale;
	}

	// dodge incoming whip attacks if Simon is close-by
	if (64 > abs(x - parPlayer.x) && instance_exists(objAttackWhip)) {
		mx_ai_next();
	}

	if (charge_duration < ++ai_counter) {
		mx_ai_next();
	}

	// only act out a single behaviour per frame
	return;
}

if (MX_AI.PATROL == ai_now) {
	sprite_index = sMelt;
	image_speed = 1;

	// slow down
	xspeed *= 0.8;

	// only act out a single behaviour per frame
	return;
}

// just in case, we should never reach this but
// if we have any undefined behaviour advance to the next one
mx_ai_next();