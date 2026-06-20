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
	
	// compose settings menu options depending on which option is selected
	if (menu_options_max_settings >= i) {
		current_setting = true == variable_global_get(menu_options_global_keys[i]) ? menu_options_settings_bool_yes : menu_options_settings_bool_no;
	} else {
		// actions do not have settings on the right
		// leave a space between the options and actions
		current_y += menu_options_spacer;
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