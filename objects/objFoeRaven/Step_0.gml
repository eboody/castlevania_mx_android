if (mx_game_is_paused_or_time_stopped()) {
	return;
}

// actions that are independent of current AI behaviour
mx_col_step_projectiles();

if (2 <= i_frames) {
	return;
}

// ignore very small speeds
if (0.1 > abs(xspeed)) {
	xspeed = 0;
}

if (0.1 > abs(yspeed)) {
	yspeed = 0;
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
	sprite_index = sprFoeRavenPerch;
	image_speed = 1;

	// face the player
	image_xscale = parPlayer.x < x ? -1 : 1;

	if (foe_is_in_view && eyesight > abs(x - parPlayer.x)) {
		if (fly_delay < ++ai_counter) {
			mx_ai_next();
		}
	}

	// only act out a single behaviour per frame
	return;
}

if (MX_AI.MOVE == ai_now) {
	sprite_index = sprFoeRaven;
	image_speed = 1;

	// face the player
	image_xscale = parPlayer.x < x ? -1 : 1;

	if (1 == ++ai_counter) {
		// aim above Simon's head
		dest_x = parPlayer.x + irandom_range(-160, 160);
		dest_y = parPlayer.y - 64;
	}

	// move to destination
	if (dest_x > x && fly_speed_max > xspeed) {
		xspeed += fly_speed;
	}
	
	if (dest_x < x && -fly_speed_max < xspeed) {
		xspeed -= fly_speed;
	}
	
	if (dest_y > y && fly_speed_max > yspeed) {
		yspeed += fly_speed;
	}
	
	if (dest_y < y && -fly_speed_max < yspeed) {
		yspeed -= fly_speed;
	}

	if (fly_duration < ai_counter) {
		mx_ai_next();
	}

	// only act out a single behaviour per frame
	return;
}
	
if (MX_AI.AIM == ai_now) {
	sprite_index = sprFoeRaven;
	image_speed = 2;

	// face the player
	image_xscale = parPlayer.x < x ? -1 : 1;

	// slow down
	xspeed *= 0.9;
	yspeed *= 0.9;

	if (0 == xspeed && 0 == yspeed) {
		if (aim_duration < ++ai_counter) {
			mx_ai_next();
		}
	}

	// only act out a single behaviour per frame
	return;
}

if (MX_AI.ATTACK == ai_now) {
	sprite_index = sprFoeRaven;
	image_speed = 0;
	image_index = 0;

	if (1 == ++ai_counter) {
		dest_y = y;
		
		// dive
		xspeed = image_xscale * 2;
		yspeed = 3 + irandom(2);
	}

	// come back up
	if (1 < ai_counter) {
		yspeed -= 0.1;
	}

	// once it rises back up, do something else
	if (dest_y > y) {
		mx_ai_next();
	}

	// only act out a single behaviour per frame
	return;
}

// just in case, we should never reach this but
// if we have any undefined behaviour advance to the next one
mx_ai_next();