if (mx_game_is_paused_or_time_stopped(false, false)) {
	return;
}

/// @desc melt, wait, raise
++turn_animation;

if (melting) {
	if (0 == turn_animation % melting_animation_speed) {
		// advance to the next frame
		image_index += 1;
		
		// transition into a puddle
		if (image_index > melting_last_frame) {
			melting = false;
			waiting = true;
			
			turn_animation = 0;
		
			sprite_index = waiting_sprite;
			image_index = 0;
		}
	}
	
	// only act out a single behaviour per frame
	return;
}

if (waiting) {
	if (0 == turn_animation % waiting_animation_speed) {
		// advance to the next frame
		image_index += 1;
		
		// loop, until start raising back up
		if (turn_animation > waiting_duration) {
			waiting = false;
			raising = true;
			
			turn_animation = 0;
		
			sprite_index = raising_sprite; // this will be manually reversed
			image_index = raising_last_frame;
			
			mx_audio_play_sfx(sndDrip);
		}
	}
	
	// only act out a single behaviour per frame
	return;
}

if (raising) {
	if (0 == turn_animation % raising_animation_speed) {
		// this will be manually reversed
		// advance to the next frame
		image_index -= 1;
		
		// transition into an enemy that hurts Simon
		if (image_index <= 0) {
			raising = false;
		
			with (instance_create_depth(x, y, depth, objFoeSkeletonBlood)) {
				image_xscale = other.image_xscale;
			}

			instance_destroy();
		}
	}
	
	// only act out a single behaviour per frame
	return;
}