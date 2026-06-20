if (mx_game_is_paused_or_time_stopped(true, true)) {
	return;
}

// actions that are independent of current AI behaviour
if (2 <= i_frames) {
	return;
}

// some enemies remain dormant until they get into view
if (sleeping) {
	return;
}

// for enemies that CAN be turned, add specific behaviour here
if (turn_undead) {
    // run in the "opposite direction" which
    // means running in the same facing
    xspeed = parPlayer.image_xscale;

    sprite_index = sprFoeSkeleton;
    image_speed = 1;

    // only act out a single behaviour per frame
    return;
}

// only become aggressive once it sees Simon
if (foe_uses_jump_hints) {
	if (abs(parPlayer.x - x) > eyesight || abs(parPlayer.y - y) > eyesight) {
		mx_ai_next(MX_AI.MOVE);
	}

	if (0 < ai_cooldown_jump) {
		--ai_cooldown_jump;
	}
}
	
mx_col_step_actor(true);

// ignore very small speeds	
if (0.1 > abs(xspeed)) {
	xspeed = 0;
}

if (foe_uses_jump_hints) {
	mx_col_on_ledge_stop();

	// while jumping, only do something else after landing
	if (!mx_col_on_ground_simple()) {
		mx_ai_next(MX_AI.JUMP);
	}
	
	// override with jump hint if applicable
	if (foe_uses_jump_hints && place_meeting(x, y, colFoeJump)) {
	    mx_ai_next(MX_AI.JUMP);
	}
}

// perform the current AI behaviour
if (MX_AI.IDLE == ai_now) {
	sprite_index = sprFoeSkeleton;
	image_speed = 0;
	
	// slow down
	xspeed *= move_speed_accel;
	
	if (foe_uses_jump_hints) {
		mx_col_on_ledge_stop();
	}
	
	// face the player
	image_xscale = parPlayer.x < x ? -1 : 1;
	
	// only prepare to aggro once Simon is near
	if (eyesight > abs(x - parPlayer.x)) {
		++ai_counter;
	}
	
	// after a little bit, do something else
	if (idle_delay <= ai_counter) {
		mx_ai_next();
	}
		
	// only act out a single behaviour per frame
	return;
}
	
if (MX_AI.MOVE == ai_now) {
	sprite_index = sprFoeSkeleton;
	image_speed = 1;
	
	if (foe_uses_jump_hints) {
		// every 2 seconds, try to return to initial spawn
		if (0 == ai_counter % mx_time_seconds(2)) {
			dest_x = xstart + irandom_range(-pace_distance_min, -pace_distance_max) + irandom_range(pace_distance_min, pace_distance_max);
		}
	} else {
		// lurch back to around initial spawn
		if (0 == ai_counter % move_frequency) {
			dest_x = xstart + irandom_range(-pace_distance_min, pace_distance_min);
		}
	}
	
	++ai_counter;
	
	// accelerate up to top speed
	if (dest_x > x && move_maxspeed > xspeed) {
		xspeed += move_speed;
	}

	if (dest_x < x && -move_maxspeed < xspeed) {
		xspeed -= move_speed;
	}
			
	if (foe_uses_jump_hints) {
		mx_col_on_ledge_stop();
	}
			
	// face the player
	image_xscale = parPlayer.x < x ? -1 : 1;
	
	if (move_duration < ai_counter) {
		mx_ai_next();
	}
	
	// only act out a single behaviour per frame
	return;
}
	
if (MX_AI.THROW == ai_now) {
	sprite_index = sprSkeletonThrow;
	image_speed = 1;
	
	// slow down
	xspeed *= move_speed_accel;
	
	// face the player
	image_xscale = parPlayer.x < x ? -1 : 1;
	
	if (1 == ++ai_counter) {
		image_index = 0;
		
		stop_point = irandom_range(2, 5);
	}
	
	// only does something else after finishing at least one throw
	
	// only act out a single behaviour per frame
	return;
}
	
if (MX_AI.JUMP == ai_now) {
	var speed_horizontal = 2;
	var speed_vertical = 3;
	
	if (foe_uses_jump_hints) {
		if (0 == ai_cooldown_jump && place_meeting(x, y, colFoeJump)) {
			////DEBUG
			//show_debug_message("Collision with colFoeJump");
		
			var collision_target = instance_place(x, y, colFoeJump);
		
			// just in case
			if (noone != collision_target) {
				// skeleton must be moving in the same direction of jump
				if (collision_target.jump_direction == image_xscale || (0 != xspeed && collision_target.jump_direction == sign(xspeed))) {
					////DEBUG
					//show_debug_message("Same direction as colFoeJump");
				
					speed_horizontal = collision_target.jump_direction * collision_target.speed_horizontal;
					speed_vertical = collision_target.speed_vertical;
				
					// we need to reset this so it will jump below
					ai_counter = 0;
				
					ai_cooldown_jump = cooldown_jump;
				} else {
					////DEBUG
					//show_debug_message("Different direction as colFoeJump");
				}
			}
		} else {
			if (0 == ai_cooldown_jump) {
				////DEBUG
				//show_debug_message("NO Collision with colFoeJump");
			}
		
			if (mx_col_on_ground()) {
				mx_ai_next();
			}
			
			return;
		}
	}
	
	sprite_index = sprFoeSkeleton;
	image_speed = 0;

	if (1 == ++ai_counter) {
		// start the jump
		yspeed += -speed_vertical;
		
		if (foe_uses_jump_hints) {
			xspeed = speed_horizontal;
		} else {
			if (x > xstart) {
				xspeed = -speed_horizontal;
			} else {
				xspeed = speed_horizontal;
			}
		}
		
		// lift off
		y -= 1;
	}
	
	if (foe_uses_jump_hints ? mx_col_on_ground() : mx_col_on_solid()) {
		if (jump_delay < ai_counter) {
			mx_ai_next();
		}
	}
	
	// only act out a single behaviour per frame
	return;
}