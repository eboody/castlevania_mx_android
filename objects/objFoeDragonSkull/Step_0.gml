if (mx_game_is_paused_or_time_stopped(true)) {
	return;
}

// actions that are independent of current AI behaviour
if (2 <= i_frames) {
	return;
}

// for enemies that CAN be turned, add specific behaviour here
if (turn_undead) {
	// just stare
	image_index = 0;

	// only act out a single behaviour per frame
	return;
}

// let skulls rest on top of each other
is_stacked = false;

if (place_meeting(x, y + 1, object_index)) {
	yspeed = 0;
	is_stacked = true;

	// stacking dragonskulls face opposite directions
	var collision_target = instance_place(x, y + 1, object_index);

	// just in case
	if (noone != collision_target) {
		image_xscale = -1 * collision_target.image_xscale;
	}
}

// revert any fall if it's already inside another one
repeat (8) {
	if (place_meeting(x, y, object_index)) {
		--y;
	}
}

////REVIEW because this does not move it should not need to be stair-aware
//mx_col_step_actor(true);
mx_col_step_actor(false);

// dragonskulls do not use flame attack on EASY
if (use_flame) {
	if (MX_AI.ATTACK > ai_now && 0 == startled_timer && flame_eyesight > abs(x - parPlayer.x) && flame_eyesight_y > abs(y - parPlayer.y)) {
		if (!is_stacked || (parPlayer.x < x && 0 > image_xscale) || (parPlayer.x >= x && 0 < image_xscale)) {
			image_index = 1;
			
			instance_create_depth(x, y, depth, objFoeDragonSkullFlame);
			
			startled_timer = startled_duration;
		}
	}

	if (0 < startled_timer) {
		--startled_timer;
		
		image_index = 1;
	}
}

// perform the current AI behaviour
if (MX_AI.IDLE == ai_now) {
	image_index = 0;

	if (0 == ++ai_counter % patrol_turn_frequency) {
		image_index = 1;

		if (!is_stacked) {
			image_xscale *= -1;
		}
	}

	// be on the look out for Simon at the same "eye-level"
	if (eyesight > abs(x - parPlayer.x) && 32 > abs(y - parPlayer.y)) {
		mx_ai_next();
	}

	// only act out a single behaviour per frame
	return;
}

if (MX_AI.AIM == ai_now) {
	if (!is_stacked) {
		// face the player
		image_xscale = parPlayer.x < x ? -1 : 1;
	}

	image_index = 0;

	// Ready! Aim! Fire!
	if (stare_duration < ++ai_counter) {
		mx_ai_next();
	}

	// only act out a single behaviour per frame
	return;
}

if (MX_AI.ATTACK == ai_now) {
	if (!is_stacked) {
		// face the player
		image_xscale = parPlayer.x < x ? -1 : 1;
	}

	if (attack_aim_duration > ai_counter) {
		image_index = 1;
	} else {
		image_index = 2;
	}

	// only fire if it's facing towards the player
	if (!is_stacked || (parPlayer.x < x && 0 > image_xscale) || (parPlayer.x >= x && 0 < image_xscale)) {
		if (attack_aim_duration < ai_counter && 0 == ai_counter % frequency) {
			instance_create_depth(x, y, depth, objFoeDragonSkullProjectile);
		}
	}

	if (attack_duration < ++ai_counter) {
		mx_ai_next();
	}

	// only act out a single behaviour per frame
	return;
}

// just in case, we should never reach this but
// if we have any undefined behaviour advance to the next one
mx_ai_next();