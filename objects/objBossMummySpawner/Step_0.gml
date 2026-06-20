if (mx_game_is_paused()) {
	return;
}

/// @desc wake up, spawn real boss
// after being open, do nothing else
if (0 < image_index) {
	return;
}

// after waking up let the real boss take over
if (coffin_awake) {
	// shaken, not stirred
	if (0 == coffin_shake % 2) {
		if (x == xstart) {
			--x;
		} else {
			x = xstart;
		}
		
		if (y == ystart) {
			--y;
		} else {
			y = ystart;
		}
	}
	
	--coffin_shake;
	
	if (0 == coffin_shake) {
		// stop shaking and open
		image_index = 1;
		
		// slam open
		mx_audio_play_sfx(sndEnemyPound);
		
		// spawn real boss
		// facing like its coffin
		with (instance_create_depth(x, y, depth, objBossMummyMX)) {
			image_xscale = other.image_xscale;
		}
		
		// does not destroy itself
	}
}

// wait until Simon walks past and approaches the end of the room
if (!coffin_awake && 128 < (parPlayer.x - x)) {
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
	
	// metal gate
	layer_sprite_alpha(boss_gate, 1);
	
	mx_audio_play_sfx(sndSimonPoundThud);

	// will start to shake and then open
	// open all coffins
	with (objBossMummySpawner) {
		coffin_awake = true;
	}
}