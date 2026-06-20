if (mx_game_is_paused_or_time_stopped()) {
	return;
}

// override hunchback's sprites
sprite_index = sprGremlin;

event_inherited();

sprite_index = mx_col_on_ground_simple() ? sprGremlin : sprGremlinJump;