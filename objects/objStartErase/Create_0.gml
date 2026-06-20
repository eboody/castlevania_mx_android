scope = global; // reduce variable lookup

// by default select the first menu option
// menu options go from 0 to menu_options_max defined below
menu_selection = 0;

// the slot menu is leaning to the right of the screen
// below the screen title
menu_text = @"Erase Game »";
menu_options_spacer = 16;
menu_options_separator = (scope.mx_ui_text_separation * 2) + menu_options_spacer;
menu_options_y = y + 8 + menu_options_spacer + scope.mx_ui_text_separation;
menu_options_x = (room_width / 3); // padding left + space for selector icon
menu_options = [
	"Empty Game",
	"Empty Game",
	"Empty Game",
	"Return to Game Select",
];
menu_options_max = array_length(menu_options) - 1; // menu options go from 0 to this number
menu_options_max_settings = 2; // last option that has game slot

// show an icon next to each option
// sprite is 16x16
menu_options_icon = sprFloatingSkull;
menu_options_icon_x = menu_options_x - 8 - 8;
menu_options_icon_y = -500; // start offscreen

// fill information from all slots
menu_slots = mx_savefile_get_slots();

for (var slot_index = 0; slot_index < 3; ++slot_index) {
	var current_slot = menu_slots[slot_index];
	
	// if started is false, we're talking about a brand new game
	if (current_slot.started) {
		// stage and time
		// difficulty and gold
		menu_options[slot_index] = mx_game_status_text(current_slot);
	}
}

// regardless of how we get to this screen we want to reset any game state to defaults
mx_game_state_reset();

// prepare
mx_gfx_colours_fill();

// create fade-in
instance_create_depth(x, y, 0, objFadeIn);