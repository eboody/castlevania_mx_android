if (mx_game_is_paused()) {
	return;
}

/// @desc wake up, spawn real boss
// wait until Simon walks past and approaches the end of the room
if (0 == fadein_timer && 48 > parPlayer.x) {
	// close off the boss arena
	instance_activate_object(colBossArena);
		
	// unlock camera from following the player
	// to get a smooth transition, instead of moving
	// the camera we have to move the target
	instance_create_depth(parPlayer.x, parPlayer.y, depth, objCameraAnchor);
	
	// pump that boss music
	mx_audio_play_bgm(bgmNothingToLose);
	
	// here we do NOT get rid of all enemies
	// so that on HARD players that try to run
	// past the XXXX will have to face BOTH at the same time
	
	// will start to fade in
	image_speed = 1;
	visible = true;
	
	// face the player
	image_xscale = parPlayer.x < x ? -1 : 1;
	
	fadein_timer = mx_time_seconds(2);
}

if (0 < fadein_timer) {
	--fadein_timer;
	
	// unlock camera from following the player
	// to following the anchor camera
	camera_set_view_target(view_camera, objCameraAnchor);
	
	if (0 == fadein_timer) {
		// to get a smooth transition, instead of moving
		// the camera we have to move the target
		with (objCameraAnchor) {
			move_towards_point(0, 0, 2);
		}
		
		// what is a man? a miserable little pile of secrets
		mx_audio_play_sfx(sndBossRoar4);
		
		// spawn real boss
		instance_create_depth(x, y, depth, objBossDraculaMX);
		
		instance_destroy();
	}
}