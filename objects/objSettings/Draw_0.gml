/// @desc menu and actions
// show title
draw_set_valign(fa_top);
draw_set_halign(fa_left);
draw_set_font(fntMessage);
draw_set_color(c_white);
draw_text(x + menu_options_spacer, y + menu_options_spacer, menu_text);

// show options
for (var i = 0; i < array_length(menu_options); ++i) {
	var current_y = y + menu_options_spacer + (i * menu_options_spacer);
	var current_colour = menu_selection == i ? cYellow : c_white;
	var current_setting = "";
	var rounded_float = 0;
	
	// compose settings menu options depending on which option is selected
	switch (i) {
		case 0: // fullscreen
			current_setting = scope.mx_settings_video_fullscreen ? menu_options_settings_bool_yes : menu_options_settings_bool_no;
				
			break;
				
		case 1: // window scale
			current_setting = "x" + string(scope.mx_settings_video_scale);
			
			// make it appear disabled in fullscreen
			if (scope.mx_settings_video_fullscreen) {
				current_colour = c_blue;
			}
				
			break;
				
		case 2: // aspect ratio
			current_setting = mx_aspect_get_label(scope.mx_settings_video_aspect);
			
			break;
				
		case 3: // sfx volume
			rounded_float = round(scope.mx_settings_audio_volume_sfx * 100);
			
			current_setting = 0 == rounded_float ? menu_options_settings_bool_no : string(rounded_float) + "%";
				
			break;
				
		case 4: // bgm volume
			rounded_float = round(scope.mx_settings_audio_volume_bgm * 100);
			
			current_setting = 0 == rounded_float ? menu_options_settings_bool_no : string(rounded_float) + "%";
				
			break;
				
		case 5: // rumble
			rounded_float = round(scope.mx_settings_input_volume_rumble * 100);
			
			current_setting = 0 == rounded_float ? menu_options_settings_bool_no : string(rounded_float) + "%";
				
			break;
				
		default: // actions do not have settings on the right
			// leave a space between the options and actions
			current_y += menu_options_spacer;
			
			break;
	}
	
	// will highlight the currently selected option
	draw_set_color(current_colour);
	
	// show the menu option
	draw_set_halign(fa_right);
	draw_text(menu_options_x, current_y, menu_options[i]);
	
	// show the corresponding settings (if any)
	draw_set_halign(fa_left);
	draw_text(menu_options_x_setting, current_y, current_setting);
}

// show icon next to each option
draw_sprite(menu_options_icon, 0, menu_options_icon_x, menu_options_icon_y);