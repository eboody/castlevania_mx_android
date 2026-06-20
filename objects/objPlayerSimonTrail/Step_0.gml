if (mx_game_is_paused()) {
	return;
}

if (mx_game_is_exit_orb_freeze()) {
	return;
}

/// @desc cull
// each trail lasts 9 frames
image_alpha -= 0.1;

if (0 >= image_alpha) {
	instance_destroy();
}