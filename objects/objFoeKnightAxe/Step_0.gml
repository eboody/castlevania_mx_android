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
	if (!idle_by_sight) {
		mx_ai_next();
	}
	
	if (foe_is_in_view) {
		// if it can see Simon
		if (noone == collision_line(x, y, parPlayer.x, parPlayer.y, colSolid, false, true)) {
			mx_ai_next();
		}
	}
	
	// only act out a single behaviour per frame
	return;
}

if (MX_AI.MOVE == ai_now) {
	sprite_index = sprAxeKnight;
	
	// aim towards Simon every so often
	if (0 == ++ai_counter % round(mx_time_seconds(0.35))) {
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
	
	if (ai_counter > mx_time_seconds(2) + turn_instance) {
		mx_ai_next();
	}
		
	// only act out a single behaviour per frame
	return;
}

if (MX_AI.ATTACK == ai_now) {
	xspeed = 0;
	
	// face the player
	image_xscale = parPlayer.x < x ? -1 : 1;
	
	if (1 == ++ai_counter) {
		// decide between high / low throw depending on Simon's distance
		//	close => random
		//	far => always low
		if (abs(x - parPlayer.x) < close_distance) {
			aim_height = irandom(1);
		} else {
			aim_height = 1;
		}
		
		// show respective sprite for throw height
		sprite_index = 0 == aim_height ? sprAxeKnightThrow : sprAxeKnightThrowLow;
		image_index = 0;
	}
	
	// gather strength to throw
	if (throw_delay == ai_counter) {
		// if Simon is above / below throw in an arc
		if (abs(parPlayer.y - y) < arc_distance) {
			aim_height = 0 == aim_height ? throw_height_high : throw_height_low;
			
			instance_create_depth(x, y + aim_height, depth, objFoeKnightAxeProjectile);
		} else {
			instance_create_depth(x, y + throw_height_arc, depth, objFoeKnightAxeProjectileArc);
		}
	} else {
		// recover from throw
		if (2 * throw_delay <= ai_counter) {
			mx_ai_next();
		}
	}
	
	// only act out a single behaviour per frame
	return;
}

// just in case, we should never reach this but
// if we have any undefined behaviour advance to the next one
mx_ai_next();