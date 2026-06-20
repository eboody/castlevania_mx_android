// after Queen Medusa, bosses are no longer affected
// by the stopwatch only their projectiles
if (mx_game_is_paused_or_time_stopped(true, true)) {
	return;
}

if (2 <= i_frames) {
	return;
}

mx_col_step_projectiles();

// gravity
yspeed += yspeed_accel;

// fall straight down
if (0 <= yspeed) {
	xspeed = 0;
}