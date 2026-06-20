// after Queen Medusa, bosses are no longer affected
// by the stopwatch only their projectiles
if (mx_game_is_paused_or_time_stopped(false, true)) {
	direction = 0;
	speed = 0; 
	
	return;
}

// resume when unpaused
direction = direction_init;
speed = speed_init;

if (!instance_exists(objBossGrimReaper)) {
	instance_destroy();
	
	return;
}

// the floor and platforms are protection against these
if (place_meeting(x, y + 1, colWall)) {
	// force display effects
	hp = 0;
	
	instance_destroy();
}