// 20:9 Android build: the application surface may not exist yet on Room Start,
// so enforce the 480x216 canvas every frame before any STOPPED/menu early-return.
if (surface_exists(application_surface)) {
	if (surface_get_width(application_surface) != 480 || surface_get_height(application_surface) != 216) {
		surface_resize(application_surface, 480, 216);
	}
}
display_set_gui_size(480, 216);

// do NOTHING if the game is not yet started or if we quit
if (MX_RUN_MODE.STOPPED == scope.mx_state_run_mode) {
	// pauses the run_time and health bar is invisible (and everything else
	// drawn by objGame for that matter). This only increases when the player
	// spawns and is used for anything before the intro, game select, load,
	// and anything after defeating the main boss: ending & credits.
	return;
}

// if we get this far, we must at least keep running the timer
// unless we are at the end game
if (MX_RUN_MODE.ENDGAME != scope.mx_state_run_mode) {
	++game_run_time_ticks;

	// we only increase the timer every second (i.e. after 60 frames)
	if (0 == game_run_time_ticks % game_get_speed(gamespeed_fps)) {
		game_run_time_ticks = 0; // don't let this get out of hand in long sessions
		scope.mx_state_run_time += 1; // second
	
		// we only need to update the on-screen timer text when the second changes
		if (scope.mx_settings_tweak_show_run_time) {
			game_gui_run_time_text = mx_string_format_time(scope.mx_state_run_time, "{0}");
		}
	}
}

// if the player is looking at the codex or status then we pause everything else
if (MX_RUN_MODE.CODEX == scope.mx_state_run_mode || MX_RUN_MODE.SHOP == scope.mx_state_run_mode) {
	return;
}

// if we get this far, we must keep track of player input
// fetch user input
mx_input_read();

// when paused we'll draw the mini-menu "Resume / Bestiary / Status / Quit" overlay
// we "pause" the gameplay but we'll still draw the GUI
// and we need to listen for menu navigation
if (MX_RUN_MODE.PAUSED == scope.mx_state_run_mode) {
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
		
			// cancel can only resume
			if (kPause) {
				menu_selection = 0;
			}
		
			// trigger the selected option
			alarm[menu_selection] = 15;
		}
	}
	
	// if we're paused we don't want to process anything else
	return;
}

// if we get this far then the game is in fact running
// this is where the player is actively controlling Simon against enemies, etc.
// but don't let the player pause / check map if they died
if ((kPause || kMap) && !instance_exists(objPlayerSimonDying)) {
	// so let's check if we paused on this frame so that we skip any more state changes
	if (kPause) {
		scope.mx_state_run_mode = MX_RUN_MODE.PAUSED;
	
		// because this obj is persistent, reset menu for next time
		menu_selection = 0;
	
		audio_pause_all();
	
		// jingle the pause is active
		mx_audio_play_sfx(sndMenuPause);
	
		// and if we paused on this frame, we can skip everything immediately
		// so we don't do anything else until the next frame
		return;
	}

	// check if we must show the status screen
	if (kMap) {
		alarm[2] = 1;
	
		// so we don't do anything else until the next frame
		return;
	}
}

// account for status bar changes
game_gui_healthbar_size = (scope.mx_state_upgrade_hp2 ? scope.mx_game_upgrade_hp2 : (scope.mx_state_upgrade_hp1 ? scope.mx_game_upgrade_hp1 : scope.mx_game_hp_start)) - 4; // index
game_gui_hp_size = scope.mx_state_hp; // index
game_gui_hearts_text = string(scope.mx_state_hearts);
game_gui_bossbar_text = scope.mx_state_boss_name;
game_gui_bossbar_size = 0;

if (0 < scope.mx_state_boss_hp && 0 < scope.mx_state_boss_hp_max) {
	game_gui_bossbar_size = ceil(24 * scope.mx_state_boss_hp / scope.mx_state_boss_hp_max); // index
}

switch (scope.mx_state_subweapon) {
	default: game_gui_subweapon_index = 0; break;
	case objItemSubDagger: game_gui_subweapon_index = 1; break;
	case objItemSubAxeMX: game_gui_subweapon_index = 2; break;
	case objItemSubHolyWaterMX: game_gui_subweapon_index = 3; break;
	case objItemSubBoomerangMX: game_gui_subweapon_index = 4; break;
	case objItemSubStopWatch: game_gui_subweapon_index = 5; break;
}