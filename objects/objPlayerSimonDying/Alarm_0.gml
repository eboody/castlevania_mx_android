/// @desc save & respawn
// if we die fighting a boss remove boss bar
scope.mx_state_boss_name = "";

// burn run_time to current save
mx_savefile_burn_state();

// on EASY or NORMAL respawn in the same room and
// carry on with subweapon and slightly less hearts and gold
if (MX_DIFFICULTY.NORMAL >= scope.mx_state_difficulty) {
	// on EASY
	// the 30 hearts thing only applies when loading from a save
	// but hp is of course maxed out according to the upgrades
	if (scope.mx_state_upgrade_hp2) {
		scope.mx_state_hp = scope.mx_game_upgrade_hp2;
	} else {
		if (scope.mx_state_upgrade_hp1) {
			scope.mx_state_hp = scope.mx_game_upgrade_hp1;
		} else {
			scope.mx_state_hp = scope.mx_game_hp_start;
		}
	}
	
	////REVIEW this supposedly causes problems?
	room_restart();
} else {
	////DEBUG
	//show_debug_message("DYING ALARM0 mx_state_slot=" + string(scope.mx_state_slot));
	
	// on other difficulties, reload from the last save
	mx_savefile_load_state(scope.mx_state_slot);
	
	room_goto(mx_game_spawn_room_goto(scope.mx_state_stage));
}