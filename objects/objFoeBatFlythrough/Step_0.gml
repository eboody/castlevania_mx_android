if (mx_game_is_paused_or_time_stopped(true)) {
	return;
}

// actions that are independent of current AI behaviour
if (2 <= i_frames) {
	return;
}

// when moving left
if (0 > image_xscale) {
	// until reaching the player, move towards it
	if (x > parPlayer.x + lead_x) {
		move_towards_point(parPlayer.x + lead_x, parPlayer.y, speed_lead);
	} else {
		// then flee
		move_towards_point(-flee_x - 1, ystart, speed_flee);
	}
} else {
	// when moving right
	// until reaching the player, move towards it
	if (x < parPlayer.x - lead_x) {
		move_towards_point(parPlayer.x - lead_x, parPlayer.y, speed_lead);
	} else {
		// then flee
		move_towards_point(room_width + flee_x + 1, ystart, speed_flee);
	}
}
	
// remove it once it's way out-of-bounds
if (
	(x + flee_x < 0)
	|| (x - flee_x > room_width)
) {
	instance_destroy(self, false);
}