scope = global; // reduce variable lookup

spawn_timer = 0;
spawn_count = MX_DIFFICULTY.HARD > scope.mx_state_difficulty ? 1 : 2;
spawn_delay = mx_time_seconds(1);

// push Simon away on NORMAL and higher difficulties
force_push_speed = MX_DIFFICULTY.HARD > scope.mx_state_difficulty ? 1 : 2;
force_push_speed = MX_DIFFICULTY.NORMAL > scope.mx_state_difficulty ? 0 : force_push_speed;