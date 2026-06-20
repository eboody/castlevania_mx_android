if (mx_game_is_paused_or_time_stopped()) {
	return;
}

/// @desc cull
// each trail lasts 9 frames
image_alpha -= 0.1;

if (0 >= image_alpha) {
	instance_destroy();
}