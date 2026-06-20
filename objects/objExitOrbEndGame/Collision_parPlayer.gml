/// @desc stop & check records
// this is exactly the same as the parent but
// we do some extra things at the end
// cannot use event_inherited() here
if (!player_collected) {
	vspeed = 0;
	visible = false;
	player_collected = true;

	// stop player (+whip +subweapons)	
	with (parPlayer) {
		player_orb_freeze = true;
	}
	
	// just in case destroy all enemies
	with (parFoe) {
		instance_destroy();
	}
		
	// stop for dramatic effect
	audio_stop_all();
	
	// play the iconic music
	// this is the new behaviour for the end of game
	// ---------------------------------------------
	// use the original Castlevania fanfare when it's the last orb
	mx_audio_play_fanfare(bgmFanfareBoss);

	// count hp + hearts after the fanfare stops playing
	alarm[2] = mx_time_seconds(5.5);
	
	// then let's freeze the run_time without stopping the game
	scope.mx_state_run_mode = MX_RUN_MODE.ENDGAME;
	
	// then we save the game for the last time
	// this will store the current run_time and remaining gold
	// save will continue to be set just before Dracula so the
	// player can try again but the run_time never goes back
	// so this can't be used to re-try for a better record
	mx_savefile_save_state();
	
	// see if the current run has broken any existing record
	var record_broken = false;
	var timestamp_now = string(date_current_datetime());
	
	// firstly, it depends on difficulty
	// secondly, lower run_time wins
	// in case of a tie, more gold wins
	switch (scope.mx_state_difficulty) {
		case MX_DIFFICULTY.EASY:
			if (
				0 == scope.mx_records.easy_run_time
				|| scope.mx_state_run_time < scope.mx_records.easy_run_time
				|| (scope.mx_state_run_time == scope.mx_records.easy_run_time && scope.mx_state_gold > scope.mx_records.easy_gold)
			) {
				record_broken = true;

				scope.mx_records.easy_run_time = scope.mx_state_run_time;
				scope.mx_records.easy_gold = scope.mx_state_gold;
				scope.mx_records.easy_timestamp = timestamp_now;
			}
		
			break;
			
		case MX_DIFFICULTY.NORMAL:
			if (
				0 == scope.mx_records.normal_run_time
				|| scope.mx_state_run_time < scope.mx_records.normal_run_time
				|| (scope.mx_state_run_time == scope.mx_records.normal_run_time && scope.mx_state_gold > scope.mx_records.normal_gold)
			) {
				record_broken = true;

				scope.mx_records.normal_run_time = scope.mx_state_run_time;
				scope.mx_records.normal_gold = scope.mx_state_gold;
				scope.mx_records.normal_timestamp = timestamp_now;
			}
		
			break;
			
		case MX_DIFFICULTY.HARD:
			if (
				0 == scope.mx_records.hard_run_time
				|| scope.mx_state_run_time < scope.mx_records.hard_run_time
				|| (scope.mx_state_run_time == scope.mx_records.hard_run_time && scope.mx_state_gold > scope.mx_records.hard_gold)
			) {
				record_broken = true;

				scope.mx_records.hard_run_time = scope.mx_state_run_time;
				scope.mx_records.hard_gold = scope.mx_state_gold;
				scope.mx_records.hard_timestamp = timestamp_now;
			}
		
			break;
			
		case MX_DIFFICULTY.NES:
			if (
				0 == scope.mx_records.nes_run_time
				|| scope.mx_state_run_time < scope.mx_records.nes_run_time
				|| (scope.mx_state_run_time == scope.mx_records.nes_run_time && scope.mx_state_gold > scope.mx_records.nes_gold)
			) {
				record_broken = true;

				scope.mx_records.nes_run_time = scope.mx_state_run_time;
				scope.mx_records.nes_gold = scope.mx_state_gold;
				scope.mx_records.nes_timestamp = timestamp_now;
			}
			
			break;
	}
	
	// save records only if any was broken
	if (record_broken) {
		mx_savefile_save_records();
		
		// inform the player there's a new record
		instance_create_depth(x, y, 0, objPopupRecord);
	}
}