if (mx_game_is_paused()) {
	return;
}

/// @desc wake up, spawn real boss
// wait until Simon gets near
if (96 > (x - parPlayer.x)) {
	// close off the boss arena
	instance_activate_object(colBossArena);
		
	// unlock camera from following the player
	// to get a smooth transition, instead of moving
	// the camera we have to move the target
	with (instance_create_depth(parPlayer.x, parPlayer.y, depth, objCameraAnchor)) {
		move_towards_point(room_width, 0, 2);
	}
	
	// unlock camera from following the player
	camera_set_view_target(view_camera, objCameraAnchor);
	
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
	
	// metal gate
	layer_sprite_alpha(boss_gate, 1);
	
	mx_audio_play_sfx(sndSimonPoundThud);

	// spawn real boss(es)
	instance_create_depth(x, y, depth, objBossFrank);
	instance_create_depth(x - 8, y - 24, depth, objBossFrankIgor);
	
	instance_destroy();
}