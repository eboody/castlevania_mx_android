/// @desc navigate entry, exit or flip codex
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
	
	// we only update the shown entry if selection changed
	for (var i = 0; i < array_length(menu_options); ++i) {
		var current_entry = menu_options[i];
		
		if (menu_selection == i) {
			 current_colour = cYellow;
		 
			 codex_sprite_index_start = current_entry.frame;
			 codex_sprite_index = current_entry.frame;
			 codex_desc_text = current_entry.desc;
		}
	}
}

// flip codex
if (kAccept || kMap) {
	// play sound for flipping
	mx_audio_play_sfx(sndMenuSelect);
	
	room_goto(rmStatus);
}

// back out to game
if (kCancel) {
	// play sound for selecting backing out
	mx_audio_play_sfx(sndWeaponWhip);
	
	// we only need to close this room
	// the current room had been set as persistent
	// so we'll go back to that
	room_goto(scope.mx_state_goto);
}

// move selection icon
//menu_options_icon_y = menu_options_y - 13 + ((menu_selection * menu_options_spacer) + scope.mx_ui_text_separation) + (menu_options_max_settings < menu_selection ? menu_options_spacer: 0);

// scroll menu
if (menu_options_scroll_start <= menu_selection) {
	y = -1 * (menu_selection - menu_options_scroll_start) * menu_options_spacer;
} else {
	y = 0; // always on the top left
}

// animate the codex entry; only has 2 frames of animation at 12/fps
if (0 == (++codex_sprite_ticks % 12)) {
	if (codex_sprite_index_start == codex_sprite_index) {
		++codex_sprite_index;
	} else {
		codex_sprite_index = codex_sprite_index_start;
	}
}