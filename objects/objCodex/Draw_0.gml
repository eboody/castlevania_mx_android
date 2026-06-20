/// @desc menu and actions

// show options
draw_set_valign(fa_top);
draw_set_halign(fa_left);
draw_set_font(fntHUD);

for (var i = 0; i < array_length(menu_options); ++i) {
	var current_y = y + menu_options_spacer + (i * menu_options_spacer);
	var current_colour = menu_selection == i ? cYellow : c_white;
	
	// will highlight the currently selected option
	draw_set_color(current_colour);
	
	// show the menu option
	draw_text(menu_options_x, current_y, menu_options[i].name);
}

// show icon next to each option
draw_sprite(menu_options_icon, 0, menu_options_icon_x, menu_options_icon_y);