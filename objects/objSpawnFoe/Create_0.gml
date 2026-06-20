scope = global; // reduce variable lookup

// Hard exclusive monsters
if (hard_only && MX_DIFFICULTY.HARD > scope.mx_state_difficulty) {
	instance_destroy(self, false);
}

// this will act as the delay between spawns
spawn_delay_counter = spawn_delay;

// counts the currently spawned instances
spawn_infinite_active = 0;

// will identify any spawned objects
spawn_unique_id = spawn_infinite ? "spawner_" + string(irandom(100)) : "";