if (mx_game_is_paused()) {
	return;
}

/// @desc physics, never cull
if (visible) {
	mx_col_step_actor(false);
}