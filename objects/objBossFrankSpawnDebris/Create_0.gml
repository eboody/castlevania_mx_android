scope = global; // reduce variable lookup

spawn_timer = 0;
spawn_timespan = mx_time_seconds(2);

// reduce frequency of debris on EASY and NORMAL
spawn_delay = mx_time_seconds(MX_DIFFICULTY.HARD <= scope.mx_state_difficulty ? 0.2 : 0.5);

// will create some right away, the rest
// will be spawned with the above delay
repeat (3) {
	instance_create_depth(x, y, depth, objBossFrankDebris);
}