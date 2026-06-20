if (mx_game_is_paused_or_time_stopped(true, false)) {
	return;
}

// actions that are independent of current AI behaviour
mx_col_step_projectiles();

// animation is manually controlled
image_speed = 0;

if (2 <= i_frames) {
	return;
}

// for enemies that CAN be turned, add specific behaviour here
if (turn_undead) {
	// "run" in the "opposite direction" which
	// means moving away from the player
	yspeed += y <= parPlayer.y ? -0.1 : +0.1;

	// but never go way beyond its maximum
	if (0 > yspeed && ystart - (2 * move_amplitude) > y) {
		y = ystart - (2 * move_amplitude);

		yspeed = 0;
	} else {
		if (0 < yspeed && ystart + (2 * move_amplitude) < y) {
			y = ystart + (2 * move_amplitude);

			yspeed = 0;
		}
	}

	// only act out a single behaviour per frame
	return;
}

// perform the current AI behaviour
if (MX_AI.IDLE == ai_now) {
	// only come out when Simon can see it
	if (!foe_is_in_view) {
		return;
	}

	// only emerge once
	if (fully_deployed) {
		mx_ai_next();

		return;
	}

	// create each part gradually
	if (0 <= spine_parts) {
		if (0 == ai_counter % spine_delay) {
			// move the head sideways to account for
			// each of the spine parts being created
			x = xstart + image_xscale * (8 + ((spine_parts_max - spine_parts) * 8));

			--spine_parts;

			with (instance_create_depth(x, y, depth, objFoeSkeledragonSpine)) {
				// each spine part will monitor its parent head
				// to match any vertical movement
				parent_head_id = other.id;

				// spine part faces the same direction as the head
				image_xscale = other.image_xscale;

				// each spine part has a unique number
				// this will determine how much it moves
				// and how long it takes to explode
				spine_position = other.spine_parts;

				// for the default 6 spine parts:
				//	part #5 will be closest to the wall
				//	part #0 will be closest to the head
				x = other.x + (-image_xscale * 8);
			}
		}

		++ai_counter;
	} else {
		// move the head a little further out
		x += image_xscale * 4;

		fully_deployed = true;

		mx_ai_next();
	}

	// only act out a single behaviour per frame
	return;
}

if (MX_AI.MOVE == ai_now) {
	// occasionally choose another height to move to
	if (0 == ai_counter % move_delay) {
		move_to = ystart + irandom_range(-move_amplitude, move_amplitude);
	}

	// keep moving to the desired height
	yspeed += move_to <= y ? -0.1 : 0.1;

	if (move_duration < ++ai_counter) {
		mx_ai_next();
	}

	// only act out a single behaviour per frame
	return;
}

if (MX_AI.AIM == ai_now) {
	// slow down
	yspeed *= 0.9;

	// prepare to attack once movement "stops"
	if (0.1 > abs(yspeed)) {
		yspeed = 0;

		if (projectile_aim_duration < ++ai_counter) {
			mx_ai_next();
		}
	}

	// only act out a single behaviour per frame
	return;
}

if (MX_AI.ATTACK == ai_now) {
	// animation is manually controlled
	image_index = 1;

	// slow down to begin attack
	yspeed *= 0.9;

	// telegraph attack to the player with a slight delay
	++ai_counter;

	if (projectile_delay < ai_counter && 0 == ai_counter % projectile_frequency) {
		// spread flames up and down
		with (instance_create_depth(x, y, depth, objFoeSkeledragonProjectile)) {
			yspeed = 0.8 * cos(other.ai_counter / other.projectile_frequency);
		}
	}

	// finish attack and do something else
	if (projectile_duration < ai_counter) {
		// animation is manually controlled
		image_index = 0;

		mx_ai_next();
	}

	// only act out a single behaviour per frame
	return;
}

// just in case, we should never reach this but
// if we have any undefined behaviour advance to the next one
mx_ai_next();