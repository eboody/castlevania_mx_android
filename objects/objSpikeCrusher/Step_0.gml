if (mx_game_is_paused_or_time_stopped(false, false)) {
	return;
}

++frame_counter;

// crusher is lowering
if (-1 == frame_direction) {
	// at the bottom
	if (frame_lowest == image_index) {
		// stay crushing for a period
		--crush_counter;
		frame_counter = -1;
		
		// only do this once
		if (!crush_active) {
			crush_active = true;
				
			// if the player is near, signal what is happening
			var current_viewport = mx_gfx_get_viewport();

			if (x > current_viewport.left - 32 && x < current_viewport.right + 32 && y > current_viewport.top - 16 && y < current_viewport.bottom + 16) {
				mx_audio_play_sfx(sndEnemyPound);
			}
		}
		
		// before reversing direction
		if (0 == crush_counter) {
			frame_direction = 1;
			
			// restart the animation
			frame_counter = 0;
		}
	} else {
		// continue lowering animation
		// lowering is twice as fast as raising
		if (-1 < frame_counter && 0 == frame_counter % (frame_wait / 2)) {
			image_index += frame_direction;
		}
	}
} else {
	// crusher is raising
	crush_active = false;
	
	// reset counter for next time it crushes
	crush_counter = crush_wait;
	
	// at the top
	if (frame_highest == image_index) {
		// reverse immediately
		frame_direction = -1;
	}
	
	// continue raising animation
	if (-1 < frame_counter && 0 == frame_counter % frame_wait) {
		image_index += frame_direction;
	}
}