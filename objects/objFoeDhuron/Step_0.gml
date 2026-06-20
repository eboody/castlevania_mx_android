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

// some enemies remain dormant until they get into view
if (sleeping) {
	return;
}

mx_col_on_ledge_stop();

// for enemies that CAN be turned, add specific behaviour here
if (turn_undead) {
	// this block never calls mx_ai_next()
	// run in the "opposite direction" which
	// means running in the same facing
	xspeed = parPlayer.image_xscale;
		
	sprite_index = sprDhuron;
	//image_speed = 1;
	
	// only act out a single behaviour per frame
	return;
}

// perform the current AI behaviour
if (MX_AI.MOVE == ai_now) {
	foe_trails = false;
	sprite_index = sprDhuron;
	mask_index = sprDhuron;
	
	// aim towards Simon every so often
	if (0 == ++ai_counter % round(mx_time_seconds(0.5))) {
		// while keeping some distance
		dest_x = parPlayer.x + (sign(parPlayer.x < x) * (safe_distance - (turn_instance/2)));
	}
	
	// quicken step
	if (foe_is_in_view) {
		if (x < dest_x && 1 > xspeed) {
			xspeed += 0.25;
		} else {
			if (x > dest_x && -1 < xspeed) {
				xspeed -= 0.25;
			}
		}
	} else {
		// wait for Simon to get into view
		xspeed = 0;
	}
	
	// face the player
	image_xscale = parPlayer.x < x ? -1 : 1;
	
	if (ai_counter > mx_time_seconds(1.5) + turn_instance) {
		mx_ai_next();
	}
		
	// only act out a single behaviour per frame
	return;
}

if (MX_AI.ATTACK == ai_now) {
	xspeed = 0;
	
	// face the player
	image_xscale = parPlayer.x < x ? -1 : 1;
	
	if (round(mx_time_seconds(0.1)) == ++ai_counter) {
		foe_trails = true;
		sprite_index = sprDhuronStab;
		mask_index = sprDhuronStab;
		image_index = 0;
	}
	
	if (round(mx_time_seconds(0.1)) <= ai_counter) {
		// thrust forward
		xspeed = image_xscale * 1.2;
		
		// spawn trails on next frame
		alarm[0] = 1;
	}
	
	if (round(mx_time_seconds(1)) < ai_counter) {
		mx_ai_next();
	}
	
	// only act out a single behaviour per frame
	return;
}

// just in case, we should never reach this but
// if we have any undefined behaviour advance to the next one
mx_ai_next();