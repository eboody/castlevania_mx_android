if (mx_game_is_paused_or_time_stopped(true, true)) {
	return;
}

mx_col_step_projectiles();

yspeed += yspeed_accel;