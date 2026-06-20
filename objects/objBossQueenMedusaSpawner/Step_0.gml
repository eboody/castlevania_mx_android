if (mx_game_is_paused()) {
	return;
}

/// @desc wake up, spawn real boss
// wait until Simon walks past and approaches the end of the room
if (0 == breakfree_timer && 48 >= parPlayer.x) {
	// close off the boss arena
	instance_activate_object(colBossArena);
		
	// unlock camera from following the player
	// to get a smooth transition, instead of moving
	// the camera we have to move the target
	instance_create_depth(parPlayer.x, parPlayer.y, depth, objCameraAnchor);
	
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
			
	// will start to break open the stone statue
	image_speed = 1;
	
	breakfree_timer = mx_time_seconds(2);
}

if (0 < breakfree_timer) {
	--breakfree_timer;
	
	if (0 == breakfree_timer % round(mx_time_seconds(0.25))) {
		mx_audio_play_sfx(sndThudWet);
		
		instance_create_depth(x, y, depth, objGibsDebris);
	}
	
	if (0 == breakfree_timer) {
		// unlock camera from following the player
		// to following the anchor camera
		camera_set_view_target(view_camera, objCameraAnchor);
		
		// to get a smooth transition, instead of moving
		// the camera we have to move the target
		with (objCameraAnchor) {
			move_towards_point(0, 0, 2);
		}
		
		mx_audio_play_sfx(sndBlockBreak);
		
		// spawn real boss
		instance_create_depth(x, y, depth, objBossQueenMedusa);
		
		instance_destroy();
	}
}