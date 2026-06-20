if (igor_is_invincible) {
	return;
}

/// @desc explosion and gib
if (0 >= hp) {
	// Frank will be very angry
	if (instance_exists(objBossFrank)) {
		mx_audio_play_sfx(sndBossRoar7);
	}
	
	instance_create_depth(x, y, depth, objFxExplosionSmall);
	instance_create_depth(x + irandom_range(-4, 4), y + spawn_gibs_height, depth, spawn_gibs);
}

// the fight is only over if Frank is dead
if (!instance_exists(objBossFrank)) {
	instance_activate_object(objExitOrb);

	with (objExitOrb) {
		alarm[0] = mx_time_seconds(0.5);
	}

	// remove boss bar
	scope.mx_state_boss_name = "";
}