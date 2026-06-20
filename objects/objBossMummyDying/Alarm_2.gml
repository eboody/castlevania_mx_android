/// @desc activate orb (if last)
// the fight is only over if there are no more mummies
if (!instance_exists(objBossMummyMX)) {
	instance_activate_object(objExitOrb);

	with (objExitOrb) {
		alarm[0] = mx_time_seconds(0.5);
	}

	// remove boss bar
	scope.mx_state_boss_name = "";
}

instance_destroy();