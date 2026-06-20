if (mx_game_is_paused()) {
	return;
}

/// @desc fall, cull
if (0 == expire_seconds) {
	instance_destroy();
	
	return;
}

if (0 == ++counter % mx_time_seconds(1)) {
	--expire_seconds;
}

// apply physics
mx_col_step_actor(false);

// slow down arc
xspeed *= 0.9;

// if it becomes stuck inside the level, hide it
visible = !(place_meeting(x, y, parSolid));

// reset any flashing
current_pal = 0;

// normal flashing
if (0 == counter % 8) {
	current_pal = 8;
}

// signal it's about to expire by flashing faster
if (2 >= expire_seconds) {
	if (0 == counter % 3) {
		current_pal = 8;
	}
}