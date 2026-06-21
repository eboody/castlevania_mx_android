/// @desc menu and actions
// show title
draw_set_valign(fa_top);
draw_set_halign(fa_left);
draw_set_font(fntMessage);
draw_set_color(c_white);
draw_text(x + menu_options_spacer, y + menu_options_spacer, menu_text);

// show options
for (var i = 0; i < array_length(menu_options); ++i) {
	var current_y = y + menu_options_spacer + (i * menu_options_separator);
	var current_colour = menu_selection == i ? cYellow : c_white;

	// actions do not have settings on the right
	//	leave a space between the options and actions
	if (menu_options_max_settings < i) {
		current_y += menu_options_spacer;
			
		if (menu_options_max == i) {
			current_y -= (menu_options_spacer + menu_options_spacer);
		}
	}
	
	// will highlight the currently selected option
	draw_set_color(current_colour);
	
	// show the menu option
	draw_text(menu_options_x, current_y, menu_options[i]);
}

// show icon next to each option
draw_sprite(menu_options_icon, 0, menu_options_icon_x, menu_options_icon_y);

// after selecting a new slot, user must choose a difficulty
if (choose_difficulty) {
	// background
	var __mx_aspect = mx_aspect_get();
	draw_sprite_stretched(sprFadeOut, 3, 0, 0, __mx_aspect.width, __mx_aspect.height);
	
	// show mini-menu "Resume / Bestiary / Status / Quit" overlay
	draw_sprite_stretched(sprBox, 0, choose_difficulty_box_x, choose_difficulty_box_y, choose_difficulty_box_width, choose_difficulty_box_height);
	draw_set_valign(fa_middle);
	draw_set_halign(fa_center);
	draw_set_font(fntHUD);
	
	for (var i = 0; i < array_length(choose_difficulty_options); ++i) {
		var current_y = choose_difficulty_options_y + menu_options_spacer + (i * menu_options_spacer);
		var current_colour = choose_difficulty_selection == i ? cYellow : c_white;
	
		// will highlight the currently selected option
		mx_gfx_draw_text_outline(choose_difficulty_options_x, current_y, c_black, current_colour, choose_difficulty_options[i]);
	}
}