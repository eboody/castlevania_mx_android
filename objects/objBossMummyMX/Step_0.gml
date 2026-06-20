// after Queen Medusa, bosses are no longer affected
// by the stopwatch only their projectiles
if (mx_game_is_paused()) {
	return;
}

// actions that are independent of current AI behaviour
//mx_col_step_actor(false);
mx_col_step_actor(true);

// ignore very small speeds
if (0.1 > abs(xspeed)) {
	xspeed = 0;
}

if (1 <= i_frames) {
	return;
}

// for enemies that CAN be turned, add specific behaviour here
if (turn_undead) {
	// run in the "opposite direction" which
	// means running in the same facing
	xspeed = parPlayer.image_xscale;

	sprite_index = sprMummy;
	image_speed = 1;

	// only act out a single behaviour per frame
	return;
}

// perform the current AI behaviour
if (MX_AI.IDLE == ai_now) {
	sprite_index = sprMummy;
	image_speed = 0;

	// stop
	xspeed = 0;

	if (1 == ++ai_counter) {
		mx_audio_play_sfx(sndBossRoar4);
	}

	// after a while do something else
	if (idle_duration < ai_counter) {
		mx_ai_next(undefined, ai_restart_pool);
	}

	// only act out a single behaviour per frame
	return;
}

if (MX_AI.MOVE == ai_now) {
	sprite_index = sprMummy;
	image_speed = 1;

	if (1 == ++ai_counter) {
		// decide to move towards / away from Simon
		// ~33% to move away
		var chance_direction = irandom(2);
		
		if (0 == chance_direction) {
			// face AWAY from the player
			image_xscale = parPlayer.x < x ? 1 : -1;
		} else {
			// face the player
			image_xscale = parPlayer.x < x ? -1 : 1;
		}
	}

	if (1 == image_xscale && walkspeed > xspeed) {
		xspeed += move_accel;
	}
	
	if (-1 == image_xscale && -walkspeed < xspeed) {
		xspeed -= move_accel;
	}

	// turn around at walls
	if (place_meeting(x + (2 * xspeed), y, colSolid)) {
		image_xscale *= -1;
	}

	if (move_duration < ai_counter) {
		mx_ai_next(undefined, ai_restart_pool);
	}

	// only act out a single behaviour per frame
	return;
}

if (MX_AI.ATTACK == ai_now) {
	sprite_index = sprMummyWhip;
	image_speed = 1;

	// stop
	xspeed = 0;

	// manually set animation
	if (1 == ++ai_counter) {
		image_index = 0;
	}

	if (attack_sfx_frame == ai_counter) {
		mx_audio_play_sfx(sndWaterSplash);
	}

	// don't allow the animation to loop
	if ((sprite_get_number(sprite_index) - 1) <= image_index) {
		image_index = sprite_get_number(sprite_index) - 1;
	}

	if (attack_duration < ai_counter) {
		mx_ai_next(undefined, ai_restart_pool);
	}

	// only act out a single behaviour per frame
	return;
}

if (MX_AI.JUMP == ai_now) {
	sprite_index = sprMummyTeleport;
	image_speed = 1;
	
	// stop everything, we're going to teleport away
	yspeed = 0;

	if (1 == ++ai_counter) {
		image_index = 0;
		
		jump_wrap_counter = 0;
	}

	// spawn melt particles
	if (0 == ai_counter % jump_teleport_frequency && (sprite_get_number(sprite_index) - 1) > image_index) {
		with (instance_create_depth(x, y + 24, depth, objBossMummyMelt)) {
			// invert because they go upwards
			image_yscale = -1;
		}
	}

	// once the animation ends, keep it hidden off-screen
	if ((sprite_get_number(sprite_index) - 1) <= image_index) {
		image_index = sprite_get_number(sprite_index) - 1;

		// teleport to a new position
		x = irandom_range(jump_x_min, jump_x_max);
		
		// remain off-screen while waiting
		y = jump_y;

		++jump_wrap_counter;

		if (jump_teleport_frequency <= jump_wrap_counter) {
			// we always want to go to DROP from here
			mx_ai_next();
		}
	}

	// only act out a single behaviour per frame
	return;
}

if (MX_AI.DROP == ai_now) {
	sprite_index = sprMummyTeleportIn;
	
	// stop everything, we're going to teleport in
	yspeed = 0;

	if (1 == ++ai_counter) {
		drop_wrap_counter = 0;
		image_index = 0;
		image_speed = 0;
	}

	// spawn melt particles
	if (0 == ai_counter % jump_teleport_frequency && (sprite_get_number(sprite_index) - 1) > image_index) {
		with (instance_create_depth(x, 0, depth, objBossMummyMelt)) {
			// coming down uses the native scaling
			image_yscale = 1;
		}
	}

	if (drop_deploy_frame == ai_counter) {
		image_index = 0;

		// drop in from above to where it first spawned
		y = ystart;
	}

	if (drop_sfx_frame <= ai_counter) {
		image_speed = 1;
	}

	// after "landing", wait a bit before doing something else
	if ((sprite_get_number(sprite_index) - 1) <= image_index) {
		image_index = sprite_get_number(sprite_index) - 1;

		++drop_wrap_counter;

		if (drop_duration < drop_wrap_counter) {
			mx_ai_next(undefined, ai_restart_pool);
		}
	}

	// only act out a single behaviour per frame
	return;
}

if (MX_AI.THROW == ai_now) {
	sprite_index = sprMummyHead;
	image_speed = 0;
	
	// stop
	xspeed = 0;

	if (1 == ++ai_counter) {
		image_index = 0;
		
		// face the player
		image_xscale = parPlayer.x < x ? -1 : 1;
	}

	// wind up
	if (throw_start < ai_counter && throw_end > ai_counter) {
		image_index = 1;

		// throw more wrappings concurrently at higher difficulties
		if (0 == ai_counter % throw_wrappings_max) {
			instance_create_depth(x, y - 16, depth, objBossMummyProjectile);
		}
	}

	// wind down
	if (throw_end_image < ai_counter) {
		image_index = 0;
	}

	// then do something else
	if (throw_duration < ai_counter) {
		mx_ai_next(undefined, ai_restart_pool);
	}

	// only act out a single behaviour per frame
	return;
}

// just in case, we should never reach this but
// if we have any undefined behaviour advance to the next one
mx_ai_next();