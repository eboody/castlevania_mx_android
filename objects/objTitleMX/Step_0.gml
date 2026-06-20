/// @desc menu navigation
// fetch user input
mx_input_read();

// start title screen animation after the fade-in finished
if (1 != image_speed && image_index < title_last_frame && !instance_exists(objFadeIn)) {
	image_speed = 1
}

// just in case, never let the animation run past the end
if (title_last_frame < image_index) {
	// stop animating title logo
	image_index = title_last_frame;
	image_speed = 0;
}

// if title logo is still animating allow user to skip and go directly to selecting
if (title_last_frame > image_index) {
	if (kAccept || kPause || kDownTap || kUpTap || kRightTap || kLeftTap) {
		// stop animating title logo
		image_index = title_last_frame;
		image_speed = 0;
	} else {
		// while the title card is still animating there's no menu navigation
		// so if the user did not skip, they also certainly didn't interact
		return;
	}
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
	
// process menu_selection (if any)
if (kAccept || kPause) {
	if (-1 == alarm[menu_selection]) {
		// play sound for selecting a menu option
		mx_audio_play_sfx(sndMenuSelect);
		
		// regardless of which option was selected, we want to stop the music
		audio_stop_sound(bgmCastlevania);
		
		// trigger the selected option
		alarm[menu_selection] = 30; // frames
	
		// create fade-out
		instance_create_depth(x, y, 0, objFadeOut);
	}
}

// move selection icon
menu_options_icon_y = menu_options_y - 13 + ((menu_selection * 16) + scope.mx_ui_text_separation);