if (mx_game_is_paused_or_time_stopped(false, false)) {
	return;
}

// actions that are independent of current AI behaviour	
mx_col_step_actor(false);

if (2 <= i_frames) {
	return;
}

// some enemies remain dormant until they get into view
if (sleeping) {
	return;
}

// for enemies that CAN be turned, add specific behaviour here
if (turn_undead) {
	// this block never calls mx_ai_next()
	hp = 0;
	
	instance_destroy();
	
	// only act out a single behaviour per frame
	return;
}

// every so often, lurch towards Simon
if (0 == ++turn_counter % turn_instance) {
	if (x <= parPlayer.x) {
		xspeed = 2;
	} else {
		if (-1 < xspeed) {
			xspeed = -2;
		}
	}
} else {
	// then gets tired and slows down
	xspeed *= 0.9;
}

// ignore very small speeds	
if (0.1 > abs(xspeed)) {
	xspeed = 0;
}

// just moves back & forth between walls and ledges
if (0 != xspeed) {
	// face where it's going
	image_xscale = 0 < xspeed ? 1 : -1;
	
	// never "meld" with another blood skeleton
	// otherwise the player will lose track of how many there are
	if (0 != xspeed) {
		if (place_meeting(x + xspeed, y, objFoeSkeletonBlood)) {
			xspeed = 0;
		}
	}
}

// animate according to movement
image_speed = abs(xspeed);