if (mx_game_is_paused()) {
	return;
}

mx_col_step_actor(false);

// slow down arc
xspeed *= 0.9;

// start by assigning the correct sprite so that draw works
// we can't do this in create because this is assigned externally
sprite_index = object_get_sprite(thrown_object_index);