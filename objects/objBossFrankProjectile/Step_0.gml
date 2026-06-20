// after Queen Medusa, bosses are no longer affected
// by the stopwatch only their projectiles
if (mx_game_is_paused_or_time_stopped()) {
	return;
}

mx_col_step_projectiles();

yspeed += yspeed_accel;

// explode on impact with the ground
if (
	place_meeting(x, y + 1, parSolid)
	|| place_meeting(x, y + 1, colPlat)
	|| place_meeting(x, y + 1, colFloor)
) {
	instance_destroy();
}