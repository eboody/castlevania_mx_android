// ignore i_frames / image_speed
if (mx_game_is_paused_or_time_stopped(false, false)) {
	// otherwise it keeps falling
	vspeed = 0;
	
	return;
}

/// @desc wait, remove tile, gen debris, sfx, etc.
// do nothing until triggered
if (!player_touched) {
	// see if player is right above it
	player_touched = place_meeting(x, y - 1, parPlayer);
	
	if (!player_touched) {
		return;
	}
	
	// begin showing signs it's about to collapse
	collapse_start_counter = 4;
	
	// collapse for real after this
	collapse_real_counter = mx_time_seconds(fall_delay_seconds);
}

// begin showing signs it's about to collapse
if (0 >= collapse_start_counter) {
	// only play the audio / generate debris once
	if (0 == collapse_start_counter) {
		mx_audio_play_sfx(sndThudWet);
		
		// generate a piece of debris
		instance_create_depth(x, y + 8, depth, objGibsDebris);
		
		--collapse_start_counter;
	}
} else {
	--collapse_start_counter;
}

// collapse for real after this
if (0 >= collapse_real_counter) {
	// only play the audio / remove tile once
	if (0 == collapse_real_counter) {
		mx_audio_play_sfx(sndCrumble);
		
		// remove tile
		if (target_layer_id) {
			tilemap_set_at_pixel(target_layer_id, 0, x, y);
		}
		
		// switch frame to show visual damage
		image_index = 1;
	}
	
	// we need to keep this running to generate debris
	--collapse_real_counter;

	// generate debris every quarter of a second
	if (0 == abs(collapse_real_counter) % mx_time_seconds(0.25)) {
		instance_create_depth(x, y + 8, depth, objGibsDebris);
	}
	
	// keep falling faster
	vspeed += fall_speed;
	
	// rotate as it falls
	// this is inverted because angles are set counter-clockwise
	image_angle -= fall_direction;
} else {
	--collapse_real_counter;
}