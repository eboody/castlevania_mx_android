if (mx_game_is_paused_or_time_stopped(false, true)) {
	return;
}

mx_col_step_projectiles();

xspeed -= image_xscale * 0.025;