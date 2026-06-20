if (mx_game_is_paused_or_time_stopped(false, false)) {
	return;
}

/// @desc generate thunder & flash
if (do_flash) {
	if (0 < flash_running) {
		--flash_running;
	
		if (0 == flash_running) {
			layer_background_blend(layer_flash, c_black);
			
			if (undefined != layer_light_sprites) {
				for (var light_index = 0; light_index < array_length(layer_light_sprites); ++light_index) {
					// "hide" the light
					layer_sprite_alpha(layer_light_sprites[light_index], 0);
				}
			}
		}
	}
}

// generate thunder & flash
if (0 == thunder_running) {
	if (0 == irandom(thunder_chance)) {
		// thunder
		mx_audio_play_sfx(sndThunder);
		
		thunder_running = thunder_delay;
		
		// flash
		if (do_flash) {
			layer_background_blend(layer_flash, c_grey);
			
			if (undefined != layer_light_sprites) {
				for (var light_index = 0; light_index < array_length(layer_light_sprites); ++light_index) {
					// "show" the light
					layer_sprite_alpha(layer_light_sprites[light_index], 0.5);
				}
			}
		
			flash_running = flash_duration;
		}
	}
} else {
	if (0 < thunder_running) {
		--thunder_running;
	}
}