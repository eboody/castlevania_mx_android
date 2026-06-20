scope = global; // reduce variable lookup

// by default select the first menu option
// menu options go from 0 to menu_options_max defined below
menu_selection = 0;

// the settings menu is on the right-hand side of the screen
// below the screen title
menu_text = @"Settings »";
menu_options_spacer = 16;
menu_options_y = y + menu_options_spacer;
menu_options_x = room_width - 8 - 32 - 64; // padding right + space for selector icon + setting 160;
menu_options_x_setting = room_width - 8 - 64; // padding right + space for selector icon 200;
menu_options_settings_bool_yes = "On";
menu_options_settings_bool_no = "Off";
menu_options = [
	"Fullscreen",
	"Window Scale",
	"Aspect Ratio",
	"Sound Volume",
	"Music Volume",
	"Controller Rumble",
	"Controls",
	"Menus",
	"Tweaks",
	"Restore Defaults",
	"Save & return to Title",
];
menu_options_max = array_length(menu_options) - 1; // menu options go from 0 to this number
menu_options_max_settings = 5; // last option that has settings change

// show an icon next to each option
// sprite is 16x16 but is not perfectly centred
menu_options_icon = sprItemHeart;
menu_options_icon_x = menu_options_x + 13;
menu_options_icon_y = -500; // start offscreen

// prepare
mx_gfx_colours_fill();

// play the settings music
mx_audio_play_bgm(bgmUnderground);

// create fade-in
instance_create_depth(x, y, 0, objFadeIn);