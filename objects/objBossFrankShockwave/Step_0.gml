// after Queen Medusa, bosses are no longer affected
// by the stopwatch only their projectiles
if (mx_game_is_paused_or_time_stopped(false, true)) {
	return;
}

mx_col_step_actor(true);

yspeed += yspeed_accel;
	
// expand outwards
x += image_xscale * 2;