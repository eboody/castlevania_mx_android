/// @desc apply critical damage
// this must be an alarm so it uses children's damage
// this is alarm 11 instead of 0 because
// some children objects may have alarms of their own
// (they shouldn't though, because Alarms don't respect pausing)

// critical hits never happen on NES Hard
if (MX_DIFFICULTY.NES <= scope.mx_state_difficulty) {
	return;
}

// never deal critical damage when the stopwatch is active
// since time stops, the chance will always be the same
if (instance_exists(objAttackStopWatch)) {
	return;
}

// never deal critical hits when the base damage is 0
// otherwise it looks weird seeing the critical hit text
if (0 >= damage) {
	return;
}

// signals to foes damage needs to be reduced to original
// after taking this critical damage
critical = true;
damage_original = damage;
damage = round(damage * critical_damage_multiplier);