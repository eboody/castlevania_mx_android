// after Queen Medusa, bosses are no longer affected
// for the final boss not even their projectiles
if (mx_game_is_paused()) {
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

if (0.1 > abs(yspeed)) {
	yspeed = 0;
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
if (MX_AI.JUMP == ai_now) {
	if (++ai_counter >= jump_delay) {
		if (!jump_done) {
			foe_is_damaged = false;
			
			sprite_index = sprDraculasGhostJump;
		
			// face the player
			image_xscale = parPlayer.x < x ? -1 : 1;
		
			// prepare to jump
			--y;
		
			// perform jump
			yspeed = -7;
			xspeed = 4 * image_xscale;
			
			// spawn trails on next frame
			alarm[0] = 1;
			
			mx_audio_play_sfx(sndBossRoar9);
			
			jump_done = true;
			foe_trails = true;
		} else {
			// do something else after it lands
			if (mx_col_on_ground_simple()) {
				sprite_index = sprDraculasGhost;
				
				// when coming from holy water jump
				foe_is_damaged = false;
				
				mx_rumble(0, mx_time_seconds(0.5), 0.8);
				mx_audio_play_sfx(sndEnemyPound);
				
				// smoke effect on each foot
				instance_create_depth(x - 16, bbox_bottom, depth, objFxSmoke);
				instance_create_depth(x + 16, bbox_bottom, depth, objFxSmoke);
				
				// reset to prepare for the next jump
				jump_done = false;
				
				// slow down
				xspeed *= 0.8;

				mx_ai_next();
			}
		}
	}
	
	// only act out a single behaviour per frame
	return;
}

if (MX_AI.ATTACK == ai_now) {
	foe_trails = false;
	sprite_index = sprDraculasGhostShoot;
	
	// face the player
	image_xscale = parPlayer.x < x ? -1 : 1;
	
	// skid around
	xspeed *= 0.95;
	
	if (attack_delay < ++ai_counter) {
		foe_is_damaged = false;
		sprite_index = sprDraculasGhostScream;
		
		if (0 == ai_counter % attack_frequency) {
			var ice_wave = 0;
			
			repeat (3) {
				instance_create_depth(parPlayer.x - attack_tolerance, 192 + 2 + ice_wave, depth, objBossDraculaCurseProjectile);
				instance_create_depth(parPlayer.x + attack_tolerance, 192 + 4 + ice_wave, depth, objBossDraculaCurseProjectile);
				
				ice_wave += 24;
			}
		}
	}
	
	if (attack_duration < ++ai_counter) {
		mx_ai_next();
	}
	
	// only act out a single behaviour per frame
	return;
}

// only used for fleeing after taking damage
if (MX_AI.POUND == ai_now) {
	sprite_index = sprDraculasGhostJump;
	
	// perform low jump, slightly backwards
	yspeed = -3;
	xspeed = 2 * -image_xscale;
	
	// force landing
	jump_done = true;
	ai_counter = jump_delay;
		
	instance_create_depth(x, bbox_bottom - 1, depth, objBossDraculaCurseSpawnShockwave);
	
	mx_ai_next(MX_AI.JUMP);
	
	// only act out a single behaviour per frame
	return;
}

if (MX_AI.FLAME == ai_now) {
	sprite_index = sprDraculasGhostScream;
	
	if (mx_time_seconds(0.5) < ++ai_counter) {
		// spawn between it and Simon
		var flame_x = parPlayer.x + (parPlayer.x < x ? 8 : -8);
		
		instance_create_depth(flame_x, flame_floor, depth, objBossDraculaCurseFlame);
	
		mx_ai_next(MX_AI.JUMP);	
	}
	
	// only act out a single behaviour per frame
	return;
}

// just in case, we should never reach this but
// if we have any undefined behaviour advance to the next one
mx_ai_next();