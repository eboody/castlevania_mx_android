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

// note: the Grim Reaper is NOT an undead. He is Death itself!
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
	sprite_index = sprDeath;
	
	// face the player
	image_xscale = parPlayer.x < x ? -1 : 1;
	
	// choose a new location to hang at
	if (0 == ++ai_counter % idle_move_duration) {
		xspeed = 0;
		yspeed = 0;
		dest_x = irandom_range(position_left, position_right);
		dest_y = irandom_range(16, 64);
	}
	
	// if it's offscreen, move it closer to the border
	// so it spends less time outside the view
	if (!foe_is_in_view) {
		if (x > dest_x && x > 384 + idle_threshold) {
			x = 384 + idle_threshold;
		}
		
		if (x < dest_x && x < 0 - idle_threshold) {
			x = -idle_threshold;
		}
	}
		
	// move towards it
	if (x < dest_x && idle_maxspeed > xspeed) {
		xspeed += idle_speed;
	}
	
	if (x > dest_x && -idle_maxspeed < xspeed) {
		xspeed -= idle_speed;
	}
	
	if (y < dest_y && idle_maxspeed > yspeed) {
		yspeed += idle_speed;
	}
	
	if (y > dest_y && -idle_maxspeed < yspeed) {
		yspeed -= idle_speed;
	}
	
	// become more aggressive as the fight goes on
	if (idle_duration <= ai_counter) {
		if (hp < hp_phase1 || mx_time_seconds(1) + idle_duration <= ai_counter) {
			mx_ai_next();
		}
	}
	
	// only act out a single behaviour per frame
	return;
}

// decide how to move
if (MX_AI.MOVE == ai_now) {
	if (MX_DIFFICULTY.HARD <= scope.mx_state_difficulty) {
		var chance_move_type = irandom(9);
		
		if (5 < chance_move_type) {
			mx_ai_next(MX_AI.PATROL);
			
			return;
		}
	}

	mx_ai_next(MX_AI.CHARGE);
	
	return;
}

// dash scross screen
if (MX_AI.CHARGE == ai_now) {
	// otherwise, dash towards Simon
	sprite_index = sprDeathDash;
	
	// dash across the screen
	yspeed = 0;
	xspeed = image_xscale * dash_speed;
	
	// "turn" when it reaches past the boundaries of the screen
	if (!foe_is_in_view) {
		// moving left
		if (0 > xspeed) {
			// telegraph arrival from the right
			if (384 + dash_telegraph_distance > x) {
				mx_audio_play_sfx(sndWaterSplash);
			}
			
			// reach turning point on the left
			if (0 - dash_turn_distance > x) {
				++ai_counter;
				
				// reverse course
				x = -dash_turn_distance;
				image_xscale = 1;
				
				// aim below Simon's belt
				// to make it easier to jump over
				y = parPlayer.y + 8;
			}
		} else {
			// moving right
			// telegraph arrival from the left
			if (0 - dash_telegraph_distance < x) {
				mx_audio_play_sfx(sndWaterSplash);
			}
			
			// reach turning point on the right
			if (384 + dash_turn_distance < x) {
				++ai_counter;
				
				// reverse course
				x = 384 + dash_turn_distance;
				image_xscale = -1;
				
				// aim below Simon's belt
				// to make it easier to jump over
				y = parPlayer.y + 8;
			}
		}
	} else {
		// do something else when it approaches the centre
		if (ai_counter > dash_maxturns && 48 > abs(x - position_centre)) {
			// hit the brakes
			xspeed *= 0.75;
			
			mx_ai_next(MX_AI.IDLE);
		}
	}
	
	// only act out a single behaviour per frame
	return;
}

// 40% to move to Simon's position, but only on HARD
if (MX_AI.PATROL == ai_now) {
	sprite_index = sprDeathScrape;
		
	// face direction of motion
	image_xscale = 0 > xspeed ? -1 : 1;
	
	// aim at Simon every so often
	if (0 == ++ai_counter % move_move_duration) {
		dest_x = parPlayer.x;
		dest_y = parPlayer.y;
	}
	
	// move towards it
	if (x < dest_x && move_maxspeed > xspeed) {
		xspeed += move_speed;
	}

	if (x > dest_x && -move_maxspeed < xspeed) {
		xspeed -= move_speed;
	}

	if (y < dest_y && move_maxspeed > yspeed) {
		yspeed += move_speed;
	}

	if (y > dest_y && -move_maxspeed < yspeed) {
		yspeed -= move_speed;
	}
	
	// become more aggressive as the fight goes on
	if (move_duration <= ai_counter) {
		if (hp < hp_phase1 || mx_time_seconds(1) + move_duration <= ai_counter) {
			mx_ai_next();
		}
	}
	
	// only act out a single behaviour per frame
	return;
}

// will decide between raining sickles, throwing scythe
// or performing the guillotine maneuvre
if (MX_AI.ATTACK == ai_now) {
	// equal chance of all attacks or just do something completly random
	var chance_attack_type = irandom(5);
	
	switch (chance_attack_type) {
		case 0: mx_ai_next(MX_AI.THROW); break;
		case 1: mx_ai_next(MX_AI.FLAME); break;
		case 2: mx_ai_next(MX_AI.DROP); break;
		case 3: mx_ai_next(MX_AI.POUND); break;
		case 4: 
			// rain is MOSTLY available if Simon is up top
			// guillotine is MOSTLY available elsewhere
			var perform_rain = 144 > parPlayer.y;
		
			mx_ai_next(perform_rain ? MX_AI.DROP : MX_AI.POUND); break;
		case 5:
			ai_step = irandom_range(-1, array_length(ai_nodes) - 1);
			
			mx_ai_next();
			
			break;
	}
	
	// only act out a single behaviour per frame
	return;
}

// throw scythe
if (MX_AI.THROW == ai_now) {
	sprite_index = sprDeathCast;

	// slow down
	xspeed *= 0.9;
	yspeed *= 0.9;
	
	// throw scythe at Simon
	if (0 == ai_counter) {
		// face the player
		image_xscale = parPlayer.x < x ? -1 : 1;
		
		instance_create_depth(x, y, depth, objBossGrimReaperScythe);
	} else {
		if (instance_exists(objBossGrimReaperScythe)) {
			// face the scythe
			image_xscale = objBossGrimReaperScythe.x < x ? -1 : 1;
			
			// pull Simon towards him
			var scythe_pull_direction = parPlayer.x < x ? 1 : -1;
			
			// before moving Simon along we must
			// check if player will be blocked
			var x_displacement = (scythe_pull_direction * scythe_pull_speed);
			
			if (
				!collision_rectangle(
					parPlayer.bbox_left + x_displacement,
					parPlayer.bbox_top,
					parPlayer.bbox_right + x_displacement,
					parPlayer.bbox_bottom,
					colSolid, false, true)
			) {
				// we can't use parPlayer.xspeed here otherwise it will:
				// lock player => parPlayer.xspeed = x_displacement;
				// accelerate player => parPlayer.xspeed += x_displacement;
				parPlayer.x += x_displacement;
			}
		}
	}
	
	// "pick-up" the scythe after it returns
	if (++ai_counter >= mx_time_seconds(1) && !instance_exists(objBossGrimReaperScythe)) {
		mx_ai_next();
	}
	
	// only act out a single behaviour per frame
	return;
}

// cast sickles around in a swirl
if (MX_AI.FLAME == ai_now) {
	sprite_index = sprDeathSummon2;
	
	// move to the centre of the screen
	if (0 == ai_counter) {
		xspeed = 0;
		yspeed = 0;
		dest_x = position_centre;
		dest_y = irandom_range(32, 80);
	}
	
	// move towards it
	if (++ai_counter < swirl_move_duration) {
		if (x < dest_x && swirl_maxspeed > xspeed) {
			xspeed += swirl_speed;
		}

		if (x > dest_x && -swirl_maxspeed < xspeed) {
			xspeed -= swirl_speed;
		}

		if (y < dest_y && swirl_maxspeed > yspeed) {
			yspeed += swirl_speed;
		}

		if (y > dest_y && -swirl_maxspeed < yspeed) {
			yspeed -= swirl_speed;
		}
		
		// face direction of motion
		image_xscale = 0 > xspeed ? -1 : 1;
	} else {
		// slow down
		xspeed *= 0.9;
		yspeed *= 0.9;
		
		// face the player
		image_xscale = parPlayer.x < x ? -1 : 1;
		
		if (0 == ai_counter % swirl_frequency) {
			// spawn in a swirl
			sickle_direction += 9;
			sickle_speed = swirl_sickle_speed;
		
			with (instance_create_depth(x, y, depth, objBossGrimReaperProjectile)) {
				direction_init = other.sickle_direction;
				speed_init = other.sickle_speed;
			}
		}
	}

	// become more aggressive as the fight goes on
	if (swirl_duration <= ai_counter) {
		if (hp < hp_phase1 || mx_time_seconds(2) + swirl_duration <= ai_counter) {
			mx_ai_next();
		}
	}
	
	// only act out a single behaviour per frame
	return;
}

// rain down sickles
if (MX_AI.DROP == ai_now) {
	sprite_index = sprDeathSummon;

	// move to the centre of the screen
	dest_x = position_centre;
	dest_y = 64;
	
	// move towards it
	if (x < dest_x && rain_maxspeed > xspeed) {
		xspeed += rain_speed;
	}

	if (x > dest_x && -rain_maxspeed < xspeed) {
		xspeed -= rain_speed;
	}

	if (y < dest_y && rain_maxspeed > yspeed) {
		yspeed += rain_speed;
	}

	if (y > dest_y && -rain_maxspeed < yspeed) {
		yspeed -= rain_speed;
	}

	// telegraph attack
	if (1 == ++ai_counter) {
		mx_audio_play_sfx(sndBossRoar4);
		
		// define empty space over Simon
		rain_empty_centre = parPlayer.x;
	} else {
		// move rain sideways, according to the motion
		rain_empty_centre += image_xscale;
		
		// reverse course once we reach the side of the screen
		if (0 > rain_empty_centre || 384 < rain_empty_centre) {
			image_xscale *= -1;
		}
	}
	
	// spawn sickles from the ceiling
	if (0 == ai_counter % rain_frequency) {
		repeat (rain_quantity) {
			// spread out over the entire width
			dest_x = irandom(384);
			
			// but don't spawn in the empty space
			if (rain_empty_spacing > abs(dest_x - rain_empty_centre)) {
				continue;
			}
			
			// straight down
			sickle_direction = 270;
			sickle_speed = rain_sickle_speed;
		
			with (instance_create_depth(dest_x, 0, depth, objBossGrimReaperProjectile)) {
				direction_init = other.sickle_direction;
				speed_init = other.sickle_speed;
			}
		}
	}
	
	// become more aggressive as the fight goes on
	if (rain_duration <= ai_counter) {
		if (hp < hp_phase1 || mx_time_seconds(2) + rain_duration <= ai_counter) {
			mx_ai_next();
		}
	}
	
	// only act out a single behaviour per frame
	return;
}

// guillotine Simon
if (MX_AI.POUND == ai_now) {
	sprite_index = sprDeathGuillotine;
	
	// face the player
	image_xscale = parPlayer.x < x ? -1 : 1;
	
	if (guillotine_down) {
		// chop down
		yspeed += (0.05 + guillotine_speed);
		
		// until we clear the screen
		if (!foe_is_in_view) {
			guillotine_down = false;
			
			// move back to sides of screen
			mx_ai_next(MX_AI.IDLE);
		}
	} else {
		// move across the ceiling
		if (48 < y) {
			yspeed = -4;
		} else {
			yspeed = 0;
		}
		
		// move towards Simon
		if (parPlayer.x > x) {
			xspeed += guillotine_speed;
		}
		
		if (parPlayer.x < x) {
			xspeed -= guillotine_speed;
		}
		
		// stop above Simon's head
		if (16 > abs(x - parPlayer.x)) {
			xspeed = 0;
			guillotine_down = true;
		}
	}
	
	// only act out a single behaviour per frame
	return;
}

// just in case, we should never reach this but
// if we have any undefined behaviour advance to the next one
mx_ai_next();