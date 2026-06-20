/// @desc menu navigation
// fetch user input
mx_input_read();

// after selecting a new slot, user must choose a difficulty
if (choose_difficulty) {
	// move selection up and down
	if (kDownTap || kUpTap) {
		// play sound for navigating menu
		mx_audio_play_sfx(sndWeaponWhip);
	
		if (kDownTap) {
			++choose_difficulty_selection;
			
			// but make sure we always wrap around the menu
			if (choose_difficulty_options_max < choose_difficulty_selection) {
				choose_difficulty_selection = 0;
			}
		}
	
		if (kUpTap) {
			--choose_difficulty_selection;
			
			// but make sure we always wrap around the menu
			if (0 > choose_difficulty_selection) {
				choose_difficulty_selection = choose_difficulty_options_max;
			}
		}
	}
	
	// process actions (if any)
	if (kAccept || kPause) {
		// play sound for selecting a menu option
		mx_audio_play_sfx(sndMenuSelect);
		
		audio_stop_sound(bgmUnderground);
		
		// make sure slot is reset
		//	store which slot is being used
		//	store difficulty selection
		//	make sure save is never mistaken for new
		mx_game_state_start(menu_selection, choose_difficulty_options[choose_difficulty_selection], choose_difficulty_selection);

		// save into the slot
		mx_savefile_save_state();
		
		// a game start always goes to the intro
		room_goto(rmIntro1);
	}
	
	// cancel back to the game select
	if (kCancel) {
		choose_difficulty = false;
	}
	
	return;
}

// move selection up and down
if (kDownTap || kUpTap) {
	// play sound for navigating menu
	mx_audio_play_sfx(sndWeaponWhip);
	
	if (kDownTap) {
		++menu_selection;
			
		// but make sure we always wrap around the menu
		if (menu_options_max < menu_selection) {
			menu_selection = 0;
		}
	}
	
	if (kUpTap) {
		--menu_selection;
			
		// but make sure we always wrap around the menu
		if (0 > menu_selection) {
			menu_selection = menu_options_max;
		}
	}
}

// process actions (if any)
if (kAccept || kPause) {
	// backing out action is handled separately below
	if (menu_options_max > menu_selection) {
		// play sound for selecting a menu option
		mx_audio_play_sfx(sndMenuSelect);
		
		// erase slot
		if (3 == menu_selection) {
			room_goto(rmStartErase);
		} else {
			var current_slot = menu_slots[menu_selection];

			// on a new game, first show difficulty menu
			if (!current_slot.started) {
				choose_difficulty = true;
			} else {
				audio_stop_sound(bgmUnderground);
				
				// load the game that was selected
				mx_savefile_load_state(menu_selection);
				
				if (MX_DIFFICULTY.EASY == scope.mx_state_difficulty) {
					scope.mx_state_hearts = 30;
				}

				if (scope.mx_debug_slot_warp) {
					if (0 == menu_selection) {
						if (noone != scope.mx_debug_slot0_start_room) {
							room_goto(scope.mx_debug_slot0_start_room);
						
							return;
						}
					}
					if (1 == menu_selection) {
						if (noone != scope.mx_debug_slot1_start_room) {
							room_goto(scope.mx_debug_slot1_start_room);
						
							return;
						}
					}
					if (2 == menu_selection) {
						if (noone != scope.mx_debug_slot2_start_room) {
							room_goto(scope.mx_debug_slot2_start_room);
						
							return;
						}
					}
				}
			
				// determine where to spawn from save file
				room_goto(mx_game_spawn_room_goto(scope.mx_state_stage));
				
				return;
			}
		}
	}
}

// back out (this still saves changes)
if (kCancel || (kAccept && menu_options_max == menu_selection)) {
	// play sound for selecting backing out
	mx_audio_play_sfx(sndWeaponWhip);
	
	// the title screen has a different bgm
	audio_stop_sound(bgmUnderground);
	
	room_goto(rmTitleMX);
}

// move selection icon
menu_options_icon_y = menu_options_y - 13 + ((menu_selection * menu_options_separator) + scope.mx_ui_text_separation) + (menu_options_max_settings < menu_selection ? (menu_options_spacer / 2): 0) - (menu_options_max == menu_selection ? (menu_options_spacer + menu_options_spacer): 0);