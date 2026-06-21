/// @desc menu and actions
// show title
draw_set_valign(fa_top);
draw_set_halign(fa_left);
draw_set_font(fntMessage);
draw_set_color(c_white);
draw_text(x + menu_options_spacer, y + menu_options_spacer, menu_text);

#region NAV-FOOTER
var menu_navigation_back = input_verb_get_icon("cancel");
var menu_navigation_reset = input_verb_get_icon("map");

// when using controllers these are glyphs
var menu_navigation_back_glyph = mx_input_get_gamepad_glyph(menu_navigation_back);
var menu_navigation_reset_glyph = mx_input_get_gamepad_glyph(menu_navigation_reset);
	
if (undefined != menu_navigation_back_glyph && undefined != menu_navigation_reset_glyph) {
	draw_sprite(menu_navigation_back_glyph.sprite, menu_navigation_back_glyph.index, menu_navigation_back_x, menu_navigation_y_glyph);
	draw_sprite(menu_navigation_reset_glyph.sprite, menu_navigation_reset_glyph.index, menu_navigation_reset_x, menu_navigation_y_glyph);
	draw_text(menu_navigation_x, menu_navigation_y, string(menu_navigation_text, menu_navigation_glyph_spacing, menu_navigation_glyph_spacing));
} else {
	// when using keyboard show as text instead
	draw_text(menu_navigation_x, menu_navigation_y, string(menu_navigation_text, menu_navigation_back, menu_navigation_reset));
}
#endregion

// show options
for (var i = 0; i < array_length(menu_options); ++i) {
	var current_y = menu_options_y + (i * menu_options_spacer);
	var current_colour = menu_selection == i ? cYellow : c_white;
	var current_setting = "";
			
	// compose settings menu options depending on which option is selected
	switch (i) {
		case 0: current_setting = input_verb_get_icon("left"); break;
		case 1: current_setting = input_verb_get_icon("right"); break;
		case 2: current_setting = input_verb_get_icon("up"); break;
		case 3: current_setting = input_verb_get_icon("down"); break;
		case 4: current_setting = input_verb_get_icon("jump"); break;
		case 5: current_setting = input_verb_get_icon("attack"); break;
		case 6: current_setting = input_verb_get_icon("subweapon"); break;
		case 7: current_setting = input_verb_get_icon("subpower"); break;
		case 8: current_setting = input_verb_get_icon("aimlock"); break;
		case 9: current_setting = input_verb_get_icon("map"); break;
		case 10: current_setting = input_verb_get_icon("pause"); break;
	}
			
	// will highlight the currently selected option
	draw_set_color(current_colour);
	
	// show the menu option
	draw_set_halign(fa_right);
	draw_text(menu_options_x, current_y, menu_options[i]);
	
	// show the corresponding settings (if any)
	// when using controllers these are glyphs
	var current_setting_glyph = mx_input_get_gamepad_glyph(current_setting);
	
	if (undefined != current_setting_glyph) {
		draw_sprite(current_setting_glyph.sprite, current_setting_glyph.index, menu_options_x_setting, current_y - menu_options_y_glyph_offset);
	} else {
		// when using keyboard show as text instead
		draw_set_halign(fa_left);
		draw_text(menu_options_x_setting, current_y, current_setting);
	}
}
		
// show icon next to each option
draw_sprite(menu_options_icon, 0, menu_options_icon_x, menu_options_icon_y);

if (input_binding_scan_in_progress()) {
	// background
	var __mx_aspect = mx_aspect_get();
	draw_sprite_stretched(sprFadeOut, 3, 0, 0, __mx_aspect.width, __mx_aspect.height);
	
	// show mini-menu "Rebinding..." overlay
	draw_sprite_stretched(sprBox, 0, rebinding_box_x, rebinding_box_y, rebinding_box_width, rebinding_box_height);
	draw_set_valign(fa_middle);
	draw_set_halign(fa_center);
	draw_set_color(c_white);
	draw_text(rebinding_options_x, rebinding_options_y, string(rebinding_box_title, round(input_binding_scan_time_remaining() / 1000)));
	draw_text(rebinding_options_x, rebinding_options_y + menu_options_spacer, "\"" + menu_options[menu_selection] + "\"");
}