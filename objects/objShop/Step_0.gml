/// @desc menu selection
// fetch user input
mx_input_read();

switch (screen_mode) {
	// 0 => simon walks to starting position
	case 0:
		// auto-skip here is done from Create event
		// allow user to skip and go directly to dialogue 1
		if (kAccept || kPause) {
			alarm[1] = 1;
		
			////REVIEW sound?
		}
		
		break;
		
	// 1 => show dialogue 1
	case 1:
		// allow dialogue to be auto-skipped
		// allow user to skip and go directly to dialogue 2
		if (scope.mx_settings_tweak_skip_shop_dialogue || kAccept || kPause) {
			screen_mode = 2;
			string_text_contents = string_text_dialogue2;
			
			// show the upgrades available for purchase
			mx_game_status_upgrade_icons_toggle(status_shop, upgrade_icons);
		
			////REVIEW sound?
		}
	
		break;
		
	// 2 => show dialogue 2
	case 2:
		// allow dialogue to be auto-skipped
		// allow user to skip and go directly to shop
		// only show if the player can buy anything
		if (scope.mx_settings_tweak_skip_shop_dialogue || kAccept || kPause || !player_has_enough_gold) {
			screen_mode = 3;
			
			// price depends on the stage store
			string_text_contents = string_text_price;
		
			// place simon on the first upgrade
			simon_object.x = simon_positions[menu_selection];
		}
		
		break;
		
	// 3 => allow user to select upgrade or none
	case 3:	
		// move selection left or right
		if (kRightTap || kLeftTap) {
			// never allow moving to a position which is unavailable for purchase
			menu_selection_test = menu_selection + (kRightTap ? 1 : -1);
		
			// but make sure we always stay inside the menu (no wrap)
			menu_selection_test = clamp(menu_selection_test, menu_options_min, menu_options_max);
			
			// keep moving until the position is available
			// or we reached the left-most position = abort
			// or we reached the right-most position = always available
			while (0 == simon_positions_timers[menu_selection_test]) {
				// if we're unable to go further left, abort
				if (menu_selection_test == menu_options_min) {
					menu_selection_test = menu_selection;
					
					break;
				}
				
				menu_selection_test = menu_selection_test + (kRightTap ? 1 : -1);
					
				// but make sure we always stay inside the menu (no wrap)
				menu_selection_test = clamp(menu_selection_test, menu_options_min, menu_options_max);
			}
			
			if (menu_selection != menu_selection_test) {
				mx_audio_play_sfx(sndSimonWalljump);
				
				menu_selection = menu_selection_test;
				
				simon_object.x = simon_positions[menu_selection];
			}
		}
		
		// show text below options?
		string_text_exit_draw = 0 < menu_selection;
			
		if (string_text_exit_draw) {
			string_text_exit = string_text_positions[menu_selection];
			string_text_exit_x = simon_positions[menu_selection];
		}
	
		// process actions (if any)
		if (kAccept || kPause) {
			screen_mode = 4;
			
			// hide the dialogue box
			layer_set_visible(dialogue_layer, false);
			
			string_text_contents = "";
			
			// hide exit sign
			string_text_exit_draw = false;
			
			// purchase anything
			if (menu_selection < menu_options_max) {
				mx_audio_play_sfx(sndPickupMoney);
				
				// remove gold
				scope.mx_state_gold -= shop_price;

				// this needs to be inverted for the icon to disappear
				status_shop.upgrade_whip1 = false;
				status_shop.upgrade_whip2 = false;
				status_shop.upgrade_hp1 = false;
				status_shop.upgrade_hp2 = false;
				status_shop.upgrade_shot1 = false;
				status_shop.upgrade_shot2 = false;

				// grant upgrade that was selected
				switch (menu_selection) {
					case 1:
						if (scope.mx_state_upgrade_whip1) {
							scope.mx_state_upgrade_whip2 = true;
							status_shop.upgrade_whip2 = true;
						} else {
							scope.mx_state_upgrade_whip1 = true;
							status_shop.upgrade_whip1 = true;
						}
						
						break;
						
					case 2:
						if (scope.mx_state_upgrade_hp1) {
							scope.mx_state_upgrade_hp2 = true;
							status_shop.upgrade_hp2 = true;
							
							scope.mx_state_hp = scope.mx_game_upgrade_hp2;
						} else {
							scope.mx_state_upgrade_hp1 = true;
							status_shop.upgrade_hp1 = true;
							
							scope.mx_state_hp = scope.mx_game_upgrade_hp1;
						}
						
						break;
					
					case 3:
						if (scope.mx_state_upgrade_shot1) {
							scope.mx_state_upgrade_shot2 = true;
							status_shop.upgrade_shot2 = true;
						} else {
							scope.mx_state_upgrade_shot1 = true;
							status_shop.upgrade_shot1 = true;
						}
						
						break;
				}
				
				// make respective icon disappear
				mx_game_status_upgrade_icons_toggle(status_shop, upgrade_icons, -500);
			}

			// start moving
			simon_object.hspeed = 1;
			
			// reset animation
			simon_object.image_index = 0;
			
			// restart animation
			simon_object.image_speed = 1;
			
			// change to walking
			simon_object.sprite_index = sprIntroSimon;
			
			// make Simon walk offscreen
			simon_object.stop_moving_at_x = 999;
				
			// restart footsteps
			simon_object.alarm[0] = 1;
				
			// trigger exit in seconds, left-most position takes the longest
			alarm[0] = simon_positions_timers[menu_selection];
		}
		
		break;
		
	// 4 => simon walks offscreen
	case 4:
		// allow dialogue to be auto-skipped
		// allow user to skip and go directly to goto room
		if (kAccept || kPause || scope.mx_settings_tweak_skip_shop_dialogue) {
			alarm[0] = 1;
			
			////REVIEW sound?
		}
		
		break;
}