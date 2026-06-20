// after Queen Medusa, bosses are no longer affected
// by the stopwatch only their projectiles
if (mx_game_is_paused_or_time_stopped(true, true)) {
	return;
}

// when coming down, reform on the floor
if (1 == image_yscale && place_meeting(x, y + 1, colSolid)) {
	instance_destroy();
}

// move (up or down)
y += image_yscale * 4;