if (mx_game_is_paused_or_time_stopped(false, false)) {
	return;
}

/// @desc random droplets around player
repeat (fx_part_num) {
	fx_part_x = irandom_range(parPlayer.x - 192, parPlayer.x + 192);
	fx_part_y = irandom_range(parPlayer.y - 200, parPlayer.y + 100);
	
	// make it rain
	part_particles_create(fx_system, fx_part_x, fx_part_y, fx_part, 5);
}