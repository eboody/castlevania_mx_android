if (mx_game_is_paused_or_time_stopped()) {
	return;
}

if (0 < --spawn_timespan) {
	if (0 >= --spawn_timer) {
		spawn_timer = spawn_delay;
		
		instance_create_depth(x, y, depth, objBossFrankDebris);
	}
} else {
	instance_destroy();
}