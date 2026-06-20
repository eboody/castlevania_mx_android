/// @desc menu navigation
// fetch user input
mx_input_read();

// but only allow menu navigation if we're not rebinding anything
if (!input_binding_scan_in_progress()) {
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
	if (kAccept) {
		switch(menu_selection) {
			case 0: rebinding_verb = "left"; break;
            case 1: rebinding_verb = "right"; break;
            case 2: rebinding_verb = "up"; break;
            case 3: rebinding_verb = "down"; break;
            case 4: rebinding_verb = "jump"; break;
            case 5: rebinding_verb = "attack"; break;
            case 6: rebinding_verb = "subweapon"; break;
            case 7: rebinding_verb = "subpower"; break;
			case 9: rebinding_verb = "aimlock"; break;
            case 10: rebinding_verb = "map"; break;
			case 11: rebinding_verb = "pause"; break;
        }
		
        //Ensure we don't scan for vk_escape as that is used for the "pause" verb (which cancels rebinding)
        //input_binding_scan_params_set([vk_escape]);
            
        //Start binding. We specify some code to execute when a new binding is inputted by the player
        //We use the basic input_binding_set_safe() function here but input_binding_set() can be used too for more complex situations
        input_binding_scan_start(function(_binding) {
			input_binding_set_safe(rebinding_verb, _binding);
			
			input_binding_set("accept", lock_accept);
			input_binding_set("cancel", lock_cancel);
		});
	}
}

// back out using a specific key / button (this still saves changes)
if (kCancel) {
	// play sound for selecting backing out
	mx_audio_play_sfx(sndWeaponWhip);
	
	room_goto(rmSettings);
}

if (kMap) {
	// play sound for resetting
	mx_audio_play_sfx(sndPickup1Up);
	
	input_system_reset();
}

// move selection icon
menu_options_icon_y = menu_options_y - 13 + ((menu_selection * menu_options_spacer) + scope.mx_ui_text_separation);