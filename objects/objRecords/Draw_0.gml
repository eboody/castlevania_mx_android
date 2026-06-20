/// @desc menu and actions
// show title
draw_set_valign(fa_top);
draw_set_halign(fa_left);
draw_set_font(fntMessage);
draw_set_color(c_white);
draw_text(x + menu_options_spacer, y + menu_options_spacer, menu_text);

// show options
for (var i = 0; i < array_length(menu_options); ++i) {
	var current_y = menu_options_y + (i * menu_options_separator);
	var current_colour = menu_selection == i ? cYellow : c_white;

	// actions do not have settings on the right
	//	leave a space between the options and actions
	if (menu_options_max_settings < i) {
		current_y += 2 * menu_options_spacer;
	} else {
		current_y += (i * menu_options_spacer / 2);
	}
	
	// will highlight the currently selected option
	draw_set_color(current_colour);
	
	// show the menu option
	draw_text(menu_options_x, current_y, menu_options[i]);
}

// show icon next to each option
draw_sprite(menu_options_icon, 0, menu_options_icon_x, menu_options_icon_y);