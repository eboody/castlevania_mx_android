if (mx_game_is_paused_or_time_stopped()) {
	return;
}

--spawn_timer;

if (0 < spawn_count && 0 >= spawn_timer) {
	--spawn_count;
	
	// while the first shockwave is immediate, delay next one
	spawn_timer = spawn_delay;
	
	// create two flames expanding in opposite directions
	instance_create_depth(x, y, depth, objBossFrankShockwave);
	
	with (instance_create_depth(x, y, depth, objBossFrankShockwave)) {
		image_xscale = -1;
	}
} else {
	// all instances have been spawned, job's done
	if (0 == spawn_count) {
		instance_destroy();
	}
}