scope = global; // reduce variable lookup

// by default select the first menu option
// menu options go from 0 to menu_options_max defined below
menu_selection = 0;

// the settings menu is on the right-hand side of the screen
// below the screen title
menu_text = @"Controls »";
menu_options_spacer = 16;
menu_options_y = y + menu_options_spacer;
menu_options_x = room_width - 8 - 32 - 64 - 64; // padding right + space for selector icon + setting 160;
menu_options_x_setting = room_width - 8 - 64 - 64; // padding right + space for selector icon 200;
menu_options = [
	"Move left",
	"Move right",
	"Climb stairs / aim up",
	"Crouch / aim down",
	"Jump",
	"Whip attack",
	"Sub-weapon attack",
	"Defensive power",
	"Lock aim",
	"Status screen",
	"Pause game",
];
menu_options_max = array_length(menu_options) - 1; // menu options go from 0 to this number

// show an icon next to each option
// sprite is 16x16 but is not perfectly centred
menu_options_icon = sprItemHeart;
menu_options_icon_x = menu_options_x + 13;
menu_options_icon_y = -500; // start offscreen

// show menu navigation at the bottom
//menu_navigation_text = input_verb_get_icon("cancel") + " = Back    " + input_verb_get_icon("map") + " = Reset Defaults";
menu_navigation_text = "{0} = Back    {1} = Reset Defaults";
menu_navigation_x = x + menu_options_spacer;
menu_navigation_y = room_height - menu_options_spacer;

// rebinding box
rebinding_box_title = "Press any key / button ({0}s)";
rebinding_box_width = 256;
rebinding_box_height = 48;
rebinding_box_x = (room_width / 2) - (rebinding_box_width / 2);
rebinding_box_y = (room_height / 2) - (rebinding_box_height / 2);
rebinding_options_x = (room_width / 2);
rebinding_options_y = rebinding_box_y + menu_options_spacer;
rebinding_verb = undefined;

// for controllers, show glyphs instead of text
menu_options_y_glyph_offset = 1;
menu_navigation_y_glyph = menu_navigation_y - 1;
menu_navigation_back_x = menu_navigation_x + 20;
menu_navigation_reset_x = menu_navigation_x + 140;
menu_navigation_glyph_spacing = "    ";

// menu bindings that will always be kept
lock_accept = input_binding_get("accept");
lock_cancel = input_binding_get("cancel");

// prepare
mx_gfx_colours_fill();

// play the settings music
mx_audio_play_bgm(bgmUnderground);

// create fade-in
instance_create_depth(x, y, 0, objFadeIn);