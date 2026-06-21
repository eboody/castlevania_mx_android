// to use RV's retro filter this code must:
//	move to Draw GUI End
//	rmMain creation order must have objMain _after_ the CRT object
// and the GUI still appears on top and unsized to screen
//	BTW surface_depth_disable(true); makes no difference
// because of this I decided to not use the retro filter

// do NOTHING if the game is not yet started or if we quit
if (MX_RUN_MODE.STOPPED == scope.mx_state_run_mode) {
	// pauses the run_time and health bar is invisible (and everything else
	// drawn by objGame for that matter). This only increases when the player
	// spawns and is used for anything before the intro, game select, load,
	// and anything after defeating the main boss: ending & credits.
	return;
}

#region DRAW RUN_TIME
if (scope.mx_settings_tweak_show_run_time) {
	draw_set_valign(fa_top);
	draw_set_halign(fa_right);
	draw_set_font(fntMessage);
	draw_set_color(c_white);
	draw_text(game_gui_run_time_text_x, game_gui_run_time_text_y, game_gui_run_time_text);
}
#endregion

// if the player is looking at the codex / status or shop then we do not draw anything else
if (MX_RUN_MODE.CODEX == scope.mx_state_run_mode || MX_RUN_MODE.SHOP == scope.mx_state_run_mode) {
	return;
}

// this is where the player actively controlling Simon against enemies, etc.
// we "paused" the gameplay but we'll still draw the GUI over it
// after triggering the end game we still want to draw this for dramatic effect
if (MX_RUN_MODE.RUNNING == scope.mx_state_run_mode || MX_RUN_MODE.PAUSED == scope.mx_state_run_mode  || MX_RUN_MODE.ENDGAME == scope.mx_state_run_mode) {
	// draw player status bar
	draw_sprite(sprHUDBackground, game_gui_healthbar_size, game_gui_base_x, game_gui_base_y);
	draw_sprite(sprHealthbar, game_gui_hp_size, game_gui_healthbar_x, game_gui_healthbar_y);
	draw_sprite(sprHUDSubweapon, game_gui_subweapon_index, game_gui_subweapon_x, game_gui_subweapon_y);
	
	draw_set_valign(fa_top);
	draw_set_halign(fa_right);
	draw_set_font(fntHUD);
	draw_set_color(c_white);
	draw_text(game_gui_hearts_text_x, game_gui_hearts_text_y, game_gui_hearts_text);
	
	// draw boss health bar & name
	if (0 < string_length(game_gui_bossbar_text)) {
		draw_sprite(sprHUDBackgroundBoss, 0, game_gui_bossbar_x, game_gui_bossbar_y);
		draw_sprite_ext(sprHealthbar, game_gui_bossbar_size, game_gui_bossbar_x, game_gui_bossbar_y, -1, 1, 0, c_white, 1);
		
		// only show boss's name if the timer is not showing because they overlap
		if (!scope.mx_settings_tweak_show_run_time) {
			draw_text(game_gui_bossbar_text_x, game_gui_bossbar_text_y, game_gui_bossbar_text);
		}
	}
}

// when paused we'll draw the mini-menu "Resume / Bestiary / Status / Quit" overlay
if (MX_RUN_MODE.PAUSED == scope.mx_state_run_mode) {
	// background to cover the gameplay area
	var __mx_aspect = mx_aspect_get();
	draw_sprite_stretched(sprFadeOut, 3, 0, 0, __mx_aspect.width, __mx_aspect.height);
	
	// show mini-menu "Resume / Bestiary / Status / Quit" overlay
	draw_sprite_stretched(sprBox, 0, menu_options_box_x, menu_options_box_y, menu_options_box_width, menu_options_box_height);
	draw_set_valign(fa_middle);
	draw_set_halign(fa_center);
	draw_set_font(fntHUD);
	
	for (var i = 0; i < array_length(menu_options); ++i) {
		var current_y = menu_options_y + menu_options_spacer + (i * menu_options_spacer);
		var current_colour = menu_selection == i ? cYellow : c_white;
	
		// will highlight the currently selected option
		mx_gfx_draw_text_outline(menu_options_x, current_y, c_black, current_colour, menu_options[i]);
	}
}