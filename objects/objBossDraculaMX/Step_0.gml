// after Queen Medusa, bosses are no longer affected
// by the stopwatch only their projectiles
if (mx_game_is_paused()) {
	return;
}

// actions that are independent of current AI behaviour
mx_col_step_projectiles();

if (2 <= i_frames) {
	return;
}
	
// note: while Dracula is undead, he is far too powerful to be turned by Simon.
//// for enemies that CAN be turned, add specific behaviour here
//if (turn_undead) {
//	// this block never calls mx_ai_next()
//	//...
//	
//	// only act out a single behaviour per frame
//	return;
//}

// perform the current AI behaviour
if (MX_AI.ATTACK == ai_now) {
	foe_trails = false;
	xspeed = 0;
	
	if (1 == ++ai_counter) {
		foe_is_damaged = false;
		foe_is_fading = false;
		
		// face the player
		image_xscale = parPlayer.x < x ? -1 : 1;
	}
	
	// only play the animation once
	if (3 <= image_index) {
		image_index = 3;
		
		// keep firing
		if (0 == ai_counter % attack_frequency) {
			instance_create_depth(x, y, depth, objBossDraculaMXProjectile);
		
			// face the player
			image_xscale = parPlayer.x < x ? -1 : 1;
		}
	}
	
	if (attack_cooldown < ai_counter) {
		// face the player
		image_xscale = parPlayer.x < x ? -1 : 1;
		
		mx_ai_next();
	}
	
	// only act out a single behaviour per frame
	return;
}

// "teleport" to a different place
if (MX_AI.MOVE == ai_now) {
	foe_is_fading = true;
	
	if (1 == ++ai_counter) {
		var move_chance = irandom(4);
		
		switch (move_chance) {
			case 0: dest_x = position_left; break;
			case 1: dest_x = position_left_centre; break;
			case 2: dest_x = position_right_centre; break;
			case 3: dest_x = position_right; break;
			case 4:
				// opposite side of Simon but closest
				if (x == dest_x) {
					if (position_left >= parPlayer.x + 48) {
						dest_x = position_left_centre;
					} else {
						if (position_left_centre >= parPlayer.x + 48) {
							dest_x = position_right_centre;
						} else {
							if (position_right_centre >= parPlayer.x + 48) {
								dest_x = position_right;
							} else {
								dest_x = position_left_centre;
							}
						}
					}
				}
				
				break;
		}

		// face the player
		image_xscale = parPlayer.x < x ? -1 : 1;
		
		// spawn trails on next frame
		alarm[0] = 1;
		
		foe_trails = true;
	}
	
	// move towards destination
	if (x < dest_x && move_maxspeed > xspeed) {
		xspeed += move_speed;
	}
	
	if (x > dest_x && -move_maxspeed < xspeed) {
		xspeed -= move_speed;
	}
	
	if (appear_duration < ++ai_counter) {
		mx_ai_next();
	}
	
	// only act out a single behaviour per frame
	return;
}

// just in case, we should never reach this but
// if we have any undefined behaviour advance to the next one
mx_ai_next();