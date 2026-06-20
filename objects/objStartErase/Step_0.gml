/// @desc menu navigation
// fetch user input
mx_input_read();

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
		// play sound for erasing a slot
		mx_audio_play_sfx(sndGlassBreak);
		
		// erase slot
		scope.mx_slot = mx_default_slot();

		mx_savefile_save_slot(menu_selection);
		
		room_goto(rmStart);
	}
}

// back out (this still saves changes)
if (kCancel || (kAccept && menu_options_max == menu_selection)) {
	// play sound for selecting backing out
	mx_audio_play_sfx(sndWeaponWhip);
	
	room_goto(rmStart);
}

// move selection icon
menu_options_icon_y = menu_options_y - 4 + ((menu_selection * menu_options_separator) + scope.mx_ui_text_separation) + (menu_options_max_settings < menu_selection ? (menu_options_spacer / 2): 0);