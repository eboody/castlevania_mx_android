scope = global; // reduce variable lookup

// by default select the first menu option
// menu options go from 0 to menu_options_max defined below
menu_selection = 0;

// the slot menu is leaning to the left of the screen
// below the screen title
menu_text = @"Records »";
menu_options_spacer = 16;
//menu_options_separator = (scope.mx_ui_text_separation * 2) + menu_options_spacer;
menu_options_separator = scope.mx_ui_text_separation + menu_options_spacer;
menu_options_y = y + 8 + menu_options_spacer + scope.mx_ui_text_separation;
menu_options_x = 64; // padding left + space for selector icon
menu_options = [
	"    EASY - no record -",
	"  NORMAL - no record -",
	"    HARD - no record -",
	"NES HARD - no record -",
	"Return to Title",
];
menu_options_max = array_length(menu_options) - 1; // menu options go from 0 to this number
menu_options_max_settings = 3; // last option that has game slot

// show an icon next to each option
// sprite is 16x16 but is not perfectly centred
menu_options_icon = sprItemHeart;
menu_options_icon_x = menu_options_x - 8 - 8;
menu_options_icon_y = -500; // start offscreen

// load records information
mx_savefile_load_records();

if (scope.mx_records.easy_run_time) {
	menu_options[0] = mx_string_format_difficulty("Easy") + mx_string_format_time(scope.mx_records.easy_run_time) + "   " +  mx_string_format_gold(scope.mx_records.easy_gold);
	menu_options[0] += "\n\n              " + mx_string_format_datetime(scope.mx_records.easy_timestamp);
}

if (scope.mx_records.normal_run_time) {
	menu_options[1] = mx_string_format_difficulty("Normal") + mx_string_format_time(scope.mx_records.normal_run_time) + "   " +  mx_string_format_gold(scope.mx_records.normal_gold);
	menu_options[1] += "\n\n              " + mx_string_format_datetime(scope.mx_records.normal_timestamp);
}

if (scope.mx_records.hard_run_time) {
	menu_options[2] = mx_string_format_difficulty("Hard") + mx_string_format_time(scope.mx_records.hard_run_time) + "   " +  mx_string_format_gold(scope.mx_records.hard_gold);
	menu_options[2] += "\n\n              " + mx_string_format_datetime(scope.mx_records.hard_timestamp);
}

if (scope.mx_records.nes_run_time) {
	menu_options[3] = mx_string_format_difficulty("NES Hard") + mx_string_format_time(scope.mx_records.nes_run_time) + "   " +  mx_string_format_gold(scope.mx_records.nes_gold);
	menu_options[3] += "\n\n              " + mx_string_format_datetime(scope.mx_records.nes_timestamp);
}

// on this screen, all we can do is return to title
menu_selection = menu_options_max;

// this never moves so it starts exactly where we need it
menu_options_icon_y = menu_options_y - 4 + (menu_options_max * menu_options_separator) + (2.5 * menu_options_spacer);

audio_stop_all();

// play the awesome 8-bit rendition of Super Castlevania IV password by Loeder
mx_audio_play_fanfare(fanRecords, 0.5);

// prepare
mx_gfx_colours_fill();

// create fade-in
instance_create_depth(x, y, 0, objFadeIn);