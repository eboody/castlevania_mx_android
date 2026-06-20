// after Queen Medusa, bosses are no longer affected
// by the stopwatch only their projectiles
if (mx_game_is_paused()) {
	return;
}

// actions that are independent of current AI behaviour
mx_col_step_actor(true);

if (1 <= i_frames) {
	return;
}

// ignore very small speeds	
if (0.1 > abs(xspeed)) {
	xspeed = 0;
}

// for enemies that CAN be turned, add specific behaviour here
if (turn_undead) {
	// this block never calls mx_ai_next()
	// run in the "opposite direction" which
	// means running in the same facing
	xspeed = parPlayer.image_xscale;

	sprite_index = sprBossFrankHalf;
	image_speed = 0.75; // slightly faster walk

	// only act out a single behaviour per frame
	return;
}

// perform the current AI behaviour
// growl at Simon
if (MX_AI.IDLE == ai_now) {
	sprite_index = sprBossFrankHalf;
	image_speed = 0;
	
	// slow down
	xspeed *= 0.75;
	
	// face the player
	image_xscale = parPlayer.x < x ? -1 : 1;
	
	if (1 == ++ai_counter) {
		mx_audio_play_sfx(sndBossRoar7);
	} else {
		if (mx_time_seconds(1) < ai_counter) {
			mx_ai_next();
		}
	}
	
	// only act out a single behaviour per frame
	return;
}

// back away, or charge if Igor is dead
if (MX_AI.MOVE == ai_now) {
	sprite_index = sprBossFrankHalf;
	image_speed = 0.5; // ponderous walk
	
	// face the player
	image_xscale = parPlayer.x < x ? -1 : 1;
	
	// become aggressive when Igor is gone
	if (!instance_exists(objBossFrankIgor) || (igor_is_invincible && hp_half > hp)) {
		mx_ai_next(MX_AI.CHARGE);
		
		return;
	}
	
	// otherwise, while Igor is alive just back away
	if (abs(xspeed) < flee_walkspeed) {
		var flee_direction = sign(x - parPlayer.x);

		if (1 == flee_direction) {
			if (192 > abs(x - parPlayer.x)) {
				xspeed += 0.3;
			} else {
				xspeed += 0.2;
			}
		} else {
			xspeed -= 0.1;
		}
	}
	
	// but try not to go past the middle
	if (x < midway_point) {
		xspeed *= 0.9;
	}
	
	if (mx_time_seconds(2) < ++ai_counter) {
		mx_ai_next();
	}
	
	// only act out a single behaviour per frame
	return;
}

// will decide between raining cobblestone, potions
// or punch depending on distance from Simon
if (MX_AI.ATTACK == ai_now) {
	if (range_medium < abs(x - parPlayer.x)) {
		mx_ai_next(MX_AI.POUND);
		
		return;
	}
	
	if (range_close < abs(x - parPlayer.x)) {
		mx_ai_next(MX_AI.THROW);
		
		return;
	}
	
	sprite_index = sprBossFrankHalfPunch;
	image_speed = 0;
	
	xspeed *= 0.9;
	
	if (mx_time_seconds(0.5) > ++ai_counter) {
		image_index = 0;
		
		xspeed = 0;
		
		// face the player
		image_xscale = parPlayer.x < x ? -1 : 1;
	} else {
		if (mx_time_seconds(0.5) == ai_counter) {
			mx_audio_play_sfx(sndTimpani);
			
			image_index = 1;
			
			// dash towards Simon
			xspeed = image_xscale * 6;
		} else {
			if (0 == xspeed && mx_time_seconds(0.75) < ai_counter) {
				mx_ai_next();
			}
		}
	}
	
	// only act out a single behaviour per frame
	return;
}

// mill about
if (MX_AI.PATROL == ai_now) {
	sprite_index = sprBossFrankHalf;
	image_speed = 0.5; // ponderous walk
	
	if (abs(xspeed) < walkspeed) {
		xspeed += 0.2 * image_xscale;
	}
	
	// face away from walls
	if (place_meeting(x + image_xscale, y, parSolid)) {
		image_xscale *= -1;
	}

	// but try not to go past the middle while Igor is alive
	if (x < midway_point && (instance_exists(objBossFrankIgor) || (igor_is_invincible && hp_half > hp))) {
		xspeed *= 0.9;
	}

	if (mx_time_seconds(2) < ++ai_counter) {
		mx_ai_next();
	}

	// only act out a single behaviour per frame
	return;
}

if (MX_AI.CHARGE == ai_now) {
	sprite_index = sprBossFrankHalf;
	image_speed = 0.75; // slightly faster walk

	if (1 == ++ai_counter) {
		// telegraph charge attack
		yspeed = -1;
		
		mx_audio_play_sfx(sndDrip);
	} else {
		if (mx_time_seconds(1) > ai_counter) {
			xspeed *= 0.75;
			
			// face the player
			image_xscale = parPlayer.x < x ? -1 : 1;
		} else {
			xspeed = image_xscale * 2;
			
			if (charge_duration < ai_counter || place_meeting(x + image_xscale, y, parSolid)) {
				mx_ai_next();
			}
		}
	}

	// only act out a single behaviour per frame
	return;
}

if (MX_AI.THROW == ai_now) {
	sprite_index = sprBossFrankHalfThrow;
	image_speed = 0;
	
	// face the player
	image_xscale = parPlayer.x < x ? -1 : 1;

	xspeed *= 0.75;

	if (round(mx_time_seconds(0.42)) == ++ai_counter) {
		image_index = 1;
				
		instance_create_depth(x, y - 24, depth, objBossFrankProjectile);
	}
	
	if (mx_time_seconds(0.75) <= ai_counter) {
		mx_ai_next();
	}
	
	// only act out a single behaviour per frame
	return;
}

if (MX_AI.POUND == ai_now) {
	sprite_index = sprBossFrankHalfGroundPound;
	image_speed = 0;
	
	if (1 == ++ai_counter) {
		pound_triggered = false;
		
		image_index = 0;
		
		// face the player
		image_xscale = parPlayer.x < x ? -1 : 1;
		
		// small jump
		xspeed = image_xscale;
		yspeed = -2;
	}

	if (0 < yspeed) {
		image_index = 1;
	}
	
	if (!pound_triggered && mx_time_seconds(0.25) < ai_counter && mx_col_on_ground()) {
		mx_rumble(0, mx_time_seconds(1), 0.8);
		mx_audio_play_sfx(sndEnemyPound);
		
		pound_triggered = true;
		
		image_index = 1;
		
		// stop and look cool
		xspeed = 0;
		
		instance_create_depth(x, y, depth, objBossFrankSpawnDebris);
	}
	
	if (pound_stun_duration < ai_counter && mx_col_on_ground()) {
		mx_ai_next();
	}
	
	// only act out a single behaviour per frame
	return;
}

if (MX_AI.FLAME == ai_now) {
	sprite_index = sprBossFrankHalfElbow;
	image_speed = 0;
	
	xspeed *= 0.75;
		
	// face the player
	image_xscale = parPlayer.x < x ? -1 : 1;
	
	if (1 == ++ai_counter) {
		image_index = 0;
	} else {
		if (mx_time_seconds(0.2) == ai_counter) {
			image_index = 1;
		} else {
			if (mx_time_seconds(0.35) < ai_counter) {
				image_index = 2;
				
				if (0 == ai_counter % flame_frequency) {
					instance_create_depth(x + (image_xscale * 24), y - 12, depth, objBossFrankFlame);
				}
				
				if (flame_duration < ai_counter) {
					mx_ai_next();
				}
			}
		}
	}
	
	// only act out a single behaviour per frame
	return;
}

// just in case, we should never reach this but
// if we have any undefined behaviour advance to the next one
mx_ai_next();