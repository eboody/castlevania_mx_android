/// @desc activate orb
instance_activate_object(orb_exit_type);

with (orb_exit_type) {
	alarm[0] = mx_time_seconds(0.5);
}

// remove boss bar
scope.mx_state_boss_name = "";

instance_destroy();