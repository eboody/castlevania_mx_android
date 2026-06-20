if (mx_game_is_paused()) {
	return;
}

/// @desc bob, pulse, end
++runtime_counter;

// invert bobbing
if (0 == runtime_counter % bob_timer) {
	bob_direction *= -1;
}

// reduce visual time remaining
if (0 == runtime_counter % pulse_timer) {
	--show_time;

	mx_audio_play_sfx(sndWeaponWatch);
}

// resume BGM and cull
if (0 == runtime_counter % cull_timer) {
	instance_destroy();
}