if (mx_game_is_paused()) {
	return;
}

if (!player_near_secret) {
	return;
}

if (!player_entered_secret && !frozen_camera && parPlayer.x > bbox_left) {
	frozen_camera = true;

	camera_set_view_target(view_camera, noone);
	////DEBUG2camera_set_view_speed(view_camera, 0, -1);
}

if (frozen_camera && !player_heard_music) {
	if (parPlayer.x > bbox_right - 128) {	
		++current_audio_volume_bgm_counter;
		
		// slow mute BGM volume
		if (0 == current_audio_volume_bgm_counter % mx_time_seconds(0.25)) {
			current_audio_volume_bgm_counter = 0;
			
			scope.mx_settings_audio_volume_bgm = clamp(scope.mx_settings_audio_volume_bgm - 0.1, 0, stored_audio_volume_bgm);
		}
	}

	if (parPlayer.x > bbox_right) {
		frozen_camera = false;
		frozen_medusas = true;
		player_entered_secret = true;
		
		// stop spawning any more medusas
		instance_deactivate_object(objSpawnFoe);

		// camera follow player
		camera_set_view_target(view_camera, stored_camera_target);
		////DEBUG2camera_set_view_speed(view_camera, -1, -1);
		
		// show banner
		instance_create_depth(0, 0, 0, objStageBannerCrimson, { stage_banner: "? ? ? ? ? ? ?" });
		
		// stop normal BGM
		audio_stop_sound(current_bgm);
	}
}

if (frozen_medusas && !frozen_camera && player_entered_secret && !player_heard_music) {
	++current_audio_volume_bgm_counter;
		
	// fast raise BGM volume
	if (0 == current_audio_volume_bgm_counter % mx_time_seconds(0.5)) {
		current_audio_volume_bgm_counter = 0;
			
		scope.mx_settings_audio_volume_bgm = clamp(scope.mx_settings_audio_volume_bgm + 0.2, 0, stored_audio_volume_bgm);
	}
		
	// play secret BGM
	if (scope.mx_settings_audio_volume_bgm == stored_audio_volume_bgm) {
		mx_audio_play_bgm_fade(secret_bgm, stored_audio_volume_bgm);
		
		player_heard_music = true;
	}
}

if (parPlayer.x < bbox_left) {
	// don't leave with no music
	if (player_entered_secret && !player_heard_music) {
		mx_audio_play_bgm(current_bgm);
	}
	
	player_near_secret = false;
	player_entered_secret = false;
	player_heard_music = false;
	frozen_camera = false;
	frozen_medusas = false;
	
	// just in case the player does not find the secret
	// camera follow player
	camera_set_view_target(view_camera, stored_camera_target);
	////DEBUG2camera_set_view_speed(view_camera, -1, -1);
	
	// restart spawning medusas
	instance_activate_object(objSpawnFoe);
}