/// @desc title and menu options
// we'll override the draw because we want to add more stuff on screen
// show the title card
draw_sprite(sprite_index, image_index, x, y);

// while the title card is still animating we never show anything else
if (title_last_frame > image_index) {
	return;
}

// show main menu options
draw_set_valign(fa_top);
draw_set_halign(fa_right);
draw_set_font(fntHUD);
mx_gfx_draw_text_outline(menu_options_x, menu_options_y, c_black, cRed, menu_text);

// show icon next to each option
draw_sprite(menu_options_icon, 0, menu_options_icon_x, menu_options_icon_y);

// show name
draw_set_colour(cGreen);
draw_text_transformed(name_x, name_y, scope.mx_app_name, 2, 2, 0);

// show version number
draw_set_halign(fa_left);
draw_set_colour(c_white);
draw_text(version_number_x, version_number_y, scope.mx_app_version);