if (mx_game_is_paused_or_time_stopped(false, true)) {
	return;
}

mx_col_step_projectiles();

/// @desc falls slightly
yspeed += 0.25;