/// @desc menu and actions
// show title
draw_set_valign(fa_top);
draw_set_halign(fa_left);
draw_set_font(fntMessage);
draw_set_color(c_white);
draw_text(x + menu_options_spacer, y + menu_options_spacer, menu_text);

// show tutorial texts
draw_text(x + tutorial_text1_x, y + tutorial_text1_y, tutorial_text1);
draw_text(x + tutorial_text2_x, y + tutorial_text2_y, tutorial_text2);
draw_text(x + tutorial_text3_x, y + tutorial_text3_y, tutorial_text3);

var tutorial_action_jump = input_verb_get_icon("jump");
var tutorial_action_down = input_verb_get_icon("down");
var tutorial_action_up = input_verb_get_icon("up");

// when using controllers these are glyphs
var tutorial_action_jump_glyph = mx_input_get_gamepad_glyph(tutorial_action_jump);
var tutorial_action_down_glyph = mx_input_get_gamepad_glyph(tutorial_action_down);
var tutorial_action_up_glyph = mx_input_get_gamepad_glyph(tutorial_action_up);
	
if (undefined != tutorial_action_jump_glyph && undefined != tutorial_action_down_glyph && undefined != tutorial_action_up_glyph) {
	draw_sprite(tutorial_action_jump_glyph.sprite, tutorial_action_jump_glyph.index, tutorial_action_jump1_x, tutorial_action_jump1_y);
	
	if (scope.mx_settings_tweak_auto_climb) {
		draw_sprite(tutorial_action_down_glyph.sprite, tutorial_action_down_glyph.index, tutorial_action_down2_x, tutorial_action_down2_y);
	} else {
		draw_sprite(tutorial_action_up_glyph.sprite, tutorial_action_up_glyph.index, tutorial_action_down2_x, tutorial_action_down2_y);
	}
	
	draw_sprite(tutorial_action_jump_glyph.sprite, tutorial_action_jump_glyph.index, tutorial_action_jump2_x, tutorial_action_jump2_y);
	draw_sprite(tutorial_action_down_glyph.sprite, tutorial_action_down_glyph.index, tutorial_action_down1_x, tutorial_action_down1_y);
	draw_text(tutorial_action_jump2_x + 16, tutorial_action_down1_y, "+");
} else {
	// when using keyboard show as text instead
	draw_set_color(cYellow);
	draw_text(tutorial_action_jump1_x, tutorial_text1_y + menu_options_spacer, tutorial_action_jump);
	
	if (scope.mx_settings_tweak_auto_climb) {
		draw_text(tutorial_action_up1_x, tutorial_text2_y + menu_options_spacer, tutorial_action_down);
	} else {
		draw_text(tutorial_action_up1_x, tutorial_text2_y + menu_options_spacer, tutorial_action_up);
	}
	
	draw_text(tutorial_action_jump2_x, tutorial_text3_y + menu_options_spacer, tutorial_action_jump + " + " + tutorial_action_down);
}