if (mx_game_is_paused()) {
	return;
}

if (mx_game_is_exit_orb_freeze()) {
	return;
}

/// @desc fall, burn out
mx_col_step_actor(false);

if (shrinking) {
	image_yscale -= 0.25;
	
	if (0 == image_yscale) {
		instance_destroy();
	}
}