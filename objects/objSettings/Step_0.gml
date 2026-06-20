/// @desc menu navigation
// fetch user input
mx_input_read();

// move selection up and down
if (kDownTap || kUpTap) {
	// play sound for navigating menu
	mx_audio_play_sfx(sndWeaponWhip);
	
	if (kDownTap) {
		++menu_selection;
		
		// skip over window scale when in fullscreen
		if (1 == menu_selection && scope.mx_settings_video_fullscreen) {
			++menu_selection;
		}
		
		// but make sure we always wrap around the menu
		if (menu_options_max < menu_selection) {
			menu_selection = 0;
		}
	}
	
	if (kUpTap) {
		--menu_selection;
		
		// skip over window scale when in fullscreen
		if (1 == menu_selection && scope.mx_settings_video_fullscreen) {
			--menu_selection;
		}
		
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
		
		// starting value change (assumed right is pressed)
		var menu_options_change_int = 1;
		var menu_options_change_float = 0.1;
		
		// determine change type
		if (kLeftTap) {
			menu_options_change_int *= -1;
			menu_options_change_float *= -1;
		}
	
		// save settings to memory
		switch (menu_selection) {
			case 0: // fullscreen
				scope.mx_settings_video_fullscreen = !scope.mx_settings_video_fullscreen;
				
				// immediately reset view
				mx_gfx_reset_window();
			
				break;
			
			case 1: // window scale
				var current_window_scale = menu_options_change_int + scope.mx_settings_video_scale;
				
				// make sure it's a valid scale
				if (scope.mx_ui_video_scale_min > current_window_scale) {
					current_window_scale = scope.mx_ui_video_scale_min;
				} else {
					if (scope.mx_ui_video_scale_max < current_window_scale) {
						current_window_scale = scope.mx_ui_video_scale_max;
					}
				}
				
				// save to memory
				scope.mx_settings_video_scale = current_window_scale;
			
				// immediately reset view
				mx_gfx_reset_window();
			
				break;
			
			case 2: // aspect ratio
				scope.mx_settings_video_aspect = mx_aspect_normalize_index(scope.mx_settings_video_aspect + menu_options_change_int);
				
				// Apply surface/window sizing and non-gameplay camera framing immediately.
				mx_aspect_apply_surface();
				mx_aspect_apply_camera(view_camera[0], false);
				mx_gfx_reset_window();
			
				break;

			case 3: // sfx volume
				var current_volume_sfx = menu_options_change_float + scope.mx_settings_audio_volume_sfx;
					
				// make sure we stay as a %
				if (1 < current_volume_sfx) {
					current_volume_sfx = 1;
				} else {
					if (0 > current_volume_sfx) {
						current_volume_sfx = 0;
					}
				}
				
				// save to memory
				scope.mx_settings_audio_volume_sfx = current_volume_sfx;
			
				break;
				
			case 4: // bgm volume
				var current_volume_bgm = menu_options_change_float + scope.mx_settings_audio_volume_bgm;
								
				// make sure we stay as a %
				if (1 < current_volume_bgm) {
					current_volume_bgm = 1;
				} else {
					if (0 > current_volume_bgm) {
						current_volume_bgm = 0;
					}
				}
				
				// save to memory
				scope.mx_settings_audio_volume_bgm = current_volume_bgm;
				
				////REVIEW but bgm only changes volume on next playback
			
				break;
				
			case 5: // rumble
				var current_volume_rumble = menu_options_change_float + scope.mx_settings_input_volume_rumble;
					
				// make sure we stay as a %
				if (1 < current_volume_rumble) {
					current_volume_rumble = 1;
				} else {
					if (0 > current_volume_rumble) {
						current_volume_rumble = 0;
					}
				}
				
				// save to memory
				scope.mx_settings_input_volume_rumble = current_volume_rumble;
			
				break;
		}
	}
}

// process actions (if any)
if (kAccept || kPause) {
	// backing out action is handled separately below
	if (menu_options_max_settings < menu_selection && menu_options_max > menu_selection) {
		// play sound for selecting a menu option
		mx_audio_play_sfx(sndMenuSelect);
		
		// controls
		if (6 == menu_selection) {
			room_goto(rmSettingsControls);
		}
		
		// menus
		if (7 == menu_selection) {
			room_goto(rmSettingsMenus);
		}
		
		// gameplay
		if (8 == menu_selection) {
			room_goto(rmSettingsTweaks);
		}
		
		// restore defaults
		if (9 == menu_selection) {
			////REVIEW also restore video?
			//mx_gfx_reset_default_settings();
			mx_audio_reset_default_settings();
			mx_rumble_reset_default_settings();
			
			// reset bgm volume
			audio_pause_all();
			audio_resume_all();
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
menu_options_icon_y = menu_options_y - 13 + ((menu_selection * menu_options_spacer) + scope.mx_ui_text_separation) + (menu_options_max_settings < menu_selection ? menu_options_spacer: 0);