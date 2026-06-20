// after Queen Medusa, bosses are no longer affected
// by the stopwatch only their projectiles
if (mx_game_is_paused_or_time_stopped()) {
	return;
}

mx_col_step_projectiles();

yspeed += yspeed_accel;

// terminal velocity
if (3 < yspeed) {
	yspeed = 3;
}