if (mx_game_is_paused_or_time_stopped(false, true)) {
	return;
}

// actions that are independent of current AI behaviour
mx_col_step_actor(false);

// ignore very small speeds
if (0.1 > abs(xspeed)) {
	xspeed = 0;
}

if (4 <= i_frames) {
	return;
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
if (MX_AI.MOVE == ai_now) {
	sprite_index = sprBossQueenMedusa;

	// face the player
	image_xscale = parPlayer.x < x ? -1 : 1;

	if (0 == ai_counter % slither_turn_frequency) {
		// pick a new destination
		dest_x = irandom_range(16, 384 - 16);
	}

	// in the second phase Gorgon will move faster
	if (hp_phase1 > hp) {
		walkspeed = walkspeed_phase2;
	}

	// keep moving
	if (dest_x > x && walkspeed > xspeed && mx_col_on_ground_simple()) {
		xspeed += slither_speed;
	}
	
	if (dest_x < x && -walkspeed < xspeed && mx_col_on_ground_simple()) {
		xspeed -= slither_speed;
	}

	if (slither_duration < ++ai_counter) {
		mx_ai_next();
	}

	// only act out a single behaviour per frame
	return;
}

if (MX_AI.JUMP == ai_now) {
	sprite_index = sprBossQueenMedusaJump;

	// face the player
	image_xscale = parPlayer.x < x ? -1 : 1;

	if (1 == ++ai_counter) {
		mx_audio_play_sfx(sndLaurel);

		// jump to the other end of the room
		// will usually go through the top of the screen
		xspeed = -(image_xscale * jump_xspeed);
		yspeed = -(random(jump_yspeed_max));

		// in the second phase jump higher and reverse horizontal direction
		if (hp_phase1 > hp) {
			yspeed -= jump_yspeed_phase2_extra;
			xspeed *= -1;
		}
	}

	if (jump_duration < ai_counter && mx_col_on_ground_simple()) {
		// stop before doing something else
		xspeed = 0;
		
		mx_ai_next();
	}

	// only act out a single behaviour per frame
	return;
}

if (MX_AI.ATTACK == ai_now) {
	sprite_index = sprBossQueenMedusaSword;

	if (1 == ++ai_counter) {
		image_index = 0;
	}

	// slow down
	xspeed *= 0.9;

	if (swipe_windup == ai_counter) {
		mx_audio_play_sfx(sndWeaponAxe);

		// lunge forward
		xspeed = image_xscale * swipe_xspeed;
	}

	// only run the animation once
	if ((sprite_get_number(sprite_index) - 1) <= image_index) {
		image_index = sprite_get_number(sprite_index) - 1;
	}

	if (swipe_duration < ai_counter) {
		// stop before doing something else
		xspeed = 0;
		
		mx_ai_next();
	}

	// only act out a single behaviour per frame
	return;
}

if (MX_AI.CHARGE == ai_now) {
	sprite_index = sprBossQueenMedusaCommand;

	// drift sideways
	xspeed = command_xspeed * image_xscale;

	if (1 == ++ai_counter) {
		// spawn snake on first frame
		instance_create_depth(x + irandom_range(-16, 16), y, depth, objBossQueenMedusaSnake);
	}

	// in the second phase keep spawning snakes
	if (hp_phase1 > hp && 0 == ai_counter % command_spawn_frequency) {
		instance_create_depth(x + irandom_range(-16, 16), y, depth, objBossQueenMedusaSnake);
	}

	// do something else after some time
	// in the second phase this takes longer to allow
	// for extra snakes to be spawned
	if ((hp_phase1 <= hp && command_duration < ai_counter) ||
		(hp_phase1 > hp && command_duration_phase2 < ai_counter)
	) {
		mx_ai_next();
	}

	// only act out a single behaviour per frame
	return;
}

if (MX_AI.POUND == ai_now) {
	sprite_index = sprBossQueenMedusaEyes;

	// slow down
	xspeed *= 0.9;

	if (1 == ++ai_counter) {
		mx_audio_play_sfx(sndBossRoar9);

		// spawn rock on first frame
		instance_create_depth(x - 16 + irandom(32), y, depth, objBossQueenMedusaProjectile);
	}

	// in the second phase keep spawning rocks
	if (hp_phase1 > hp && 0 == ai_counter % rocks_spawn_frequency) {
		instance_create_depth(x - 16 + irandom(32), y, depth, objBossQueenMedusaProjectile);
	}

	// do something else after some time
	// in the second phase this takes longer to allow
	// for extra rocks to be spawned
	if ((hp_phase1 <= hp && rocks_duration < ai_counter) ||
		(hp_phase1 > hp && rocks_duration_phase2 < ai_counter)
	) {
		mx_ai_next();
	}

	// only act out a single behaviour per frame
	return;
}

if (MX_AI.FLAME == ai_now) {
	sprite_index = sprBossQueenMedusaEyes;

	// face the player
	image_xscale = parPlayer.x < x ? -1 : 1;

	// slow down
	xspeed *= 0.9;

	// telegraph attack to the player
	if (1 == ++ai_counter) {
		image_index = 0;
		
		mx_audio_play_sfx(sndBossDie7);
	}

	if (gaze_duration < ai_counter) {
		xspeed = 0;

		// unleash gaze attack
		instance_create_depth(x, y, depth, objBossQueenMedusaGaze);

		// immediately do something else
		mx_ai_next();
	}

	// only act out a single behaviour per frame
	return;
}

// just in case, we should never reach this but
// if we have any undefined behaviour advance to the next one
mx_ai_next();