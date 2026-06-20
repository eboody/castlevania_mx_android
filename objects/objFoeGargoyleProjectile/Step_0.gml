if (mx_game_is_paused_or_time_stopped(true, true)) {
	return;
}

// keep travelling as it was before the paused
hspeed = xspeed;
vspeed = yspeed;