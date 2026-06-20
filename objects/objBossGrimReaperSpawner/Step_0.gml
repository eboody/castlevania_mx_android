if (mx_game_is_paused()) {
	return;
}

/// @desc wake up, spawn real boss
// wait until Simon walks past and approaches the end of the room
if (0 == appear_timer && 48 > parPlayer.x) {
	// close off the boss arena
	instance_activate_object(colBossArena);
	
	// pump that boss music
	mx_audio_play_bgm(bgmPoisonMind);
		
	// get rid of all enemies
	with (parFoe) {
		// usually, foes only spawn treasure if their hp is zero when destroyed
		// by destroying the objects without zeroing their hp no treasure will spawn
		instance_destroy();
	}
	
	// and spawners
	instance_destroy(objSpawnFoe);
	
	// unlock camera from following the player
	// to following the anchor camera
	camera_set_view_target(view_camera, objCameraAnchor);
		
	// to get a smooth transition, instead of moving
	// the camera we have to move the target
	with (objCameraAnchor) {
		move_towards_point(0, 0, 2);
	}
			
	// will start to phase in the reaper
	image_speed = 0.5;
	
	appear_timer = mx_time_seconds(2);
	
	// evil laugh
	mx_audio_play_sfx(sndBossRoar4);
	
	// float down
	vspeed = 0.25;
}

if (0 < appear_timer) {
	--appear_timer;
	
	if (0 == appear_timer) {
		// spawn real boss
		instance_create_depth(x, y, depth, objBossGrimReaper);
		
		instance_destroy();
	}
}