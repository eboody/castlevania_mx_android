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

// move setting left or right
if (kRightTap || kLeftTap) {
	if (menu_options_max_settings >= menu_selection) {
		// play sound for changing setting
		mx_audio_play_sfx(sndMenuSelect);

		// save to memory
		var global_key = menu_options_global_keys[menu_selection];
		
		variable_global_set(global_key, !variable_global_get(global_key));
	}
}

// back out (this still saves changes)
if (kCancel || (kAccept && menu_options_max == menu_selection)) {
	// play sound for selecting backing out
	mx_audio_play_sfx(sndWeaponWhip);
	
	// the settings screen has the same bgm
	// so there's no point stopping it
	
	room_goto(rmSettings);
}

// move selection icon
menu_options_icon_y = menu_options_y - 13 + ((menu_selection * menu_options_spacer) + scope.mx_ui_text_separation) + (menu_options_max_settings < menu_selection ? menu_options_spacer: 0);