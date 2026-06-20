if (mx_game_is_paused()) {
	return;
}

/// @desc wake up, spawn real boss
// after waking up let the real boss take over
if (0 < image_index) {
	// spawn real boss
	instance_create_depth(x, y + 8, depth, objBossPhantomBatMX);
	
	instance_destroy();
}

// wait until Simon walks past and approaches the end of the room
if (0 == image_index && 96 < (parPlayer.x - x)) {
	// close off the boss arena
	instance_activate_object(colBossArena);
		
	// unlock camera from following the player
	camera_set_view_target(view_camera, noone);
	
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

	// will open wings menacingly in this frame
	image_index = 1;
}