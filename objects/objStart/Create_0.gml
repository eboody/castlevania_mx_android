scope = global; // reduce variable lookup

// by default select the first menu option
// menu options go from 0 to menu_options_max defined below
menu_selection = 0;

// the slot menu fills the entire screen, slightly to the right
// below the screen title
menu_text = @""; // there's no space for title in this screen
menu_options_spacer = 16;
menu_options_separator = (scope.mx_ui_text_separation * 2) + menu_options_spacer;
menu_options_y = y + 8 + menu_options_spacer;
menu_options_x = x + 8 + 32; // padding left + space for selector icon
menu_options = [
	"Start a New Game",
	"Start a New Game",
	"Start a New Game",
	"Erase Game",
	"Return to Title",
];
menu_options_max = array_length(menu_options) - 1; // menu options go from 0 to this number
menu_options_max_settings = 2; // last option that has game slot

// show an icon next to each option
// sprite is 16x16 but is not perfectly centred
menu_options_icon = sprItemHeart;
menu_options_icon_x = x + 8 + 13;
menu_options_icon_y = -500; // start offscreen

// difficulty submenu
choose_difficulty = false;
choose_difficulty_box_width = 96;
choose_difficulty_box_height = scope.mx_debug_konami_code ? 80 : 64;
choose_difficulty_box_x = (room_width / 2) - (choose_difficulty_box_width / 2);
choose_difficulty_box_y = (room_height / 2) - (choose_difficulty_box_height / 2);
choose_difficulty_selection = 1; // Normal by default
choose_difficulty_options = [
	"Easy",
	"Normal",
	"Hard",
];

if (scope.mx_debug_konami_code) {
	array_push(choose_difficulty_options, "NES Hard");
}

choose_difficulty_options_max = array_length(choose_difficulty_options) - 1; // menu options go from 0 to this number
choose_difficulty_options_x = (room_width / 2);
choose_difficulty_options_y = choose_difficulty_box_y + 4;

// fill information from all slots
menu_slots = mx_savefile_get_slots();

// the upgrade icons will be hidden for new game or for slots which have not purchased them
// they will be moved offscreen (up) and moved back if they should be visible
// fetch upgrade icon ids and hide all of them
upgrade_icons = mx_game_status_upgrade_icons_get_reset();

for (var slot_index = 0; slot_index < 3; ++slot_index) {
	var current_slot = menu_slots[slot_index];
	
	// if started is false, we're talking about a brand new game
	if (current_slot.started) {
		// stage and time
		// difficulty and gold
		menu_options[slot_index] = mx_game_status_text(current_slot);
		
		// show any upgrades that have been purchased by this save slot
		mx_game_status_upgrade_icons_toggle(current_slot, upgrade_icons[slot_index]);
	}
}

// regardless of how we get to this screen we want to reset any game state to defaults
mx_game_state_reset();

// prepare
mx_gfx_colours_fill();

// play the game select music
mx_audio_play_bgm(bgmUnderground);

// create fade-in
instance_create_depth(x, y, 0, objFadeIn);