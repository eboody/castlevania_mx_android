scope = global; // reduce variable lookup

// by default select the first menu option
// menu options go from 0 to menu_options_max defined below
menu_selection = 0;

// the main menu is on the right-hand side of the screen, under the title logo
menu_options_x = room_width - 8 - 32; // padding right + space for selector icon
menu_options_y = sprite_height - 8;
menu_options_break = "\n";
menu_options = [
	"START",
	"SETTINGS",
	"RECORDS",
	"CREDITS",
	"QUIT",
]; // every item MUST have a corresponding Alarm to trigger
menu_options_max = array_length(menu_options) - 1; // menu options go from 0 to this number

// show an icon next to each option
// sprite is 16x16 but is not perfectly centred
menu_options_icon = sprItemHeart;
menu_options_icon_x = menu_options_x + 13;
menu_options_icon_y = -500; // start offscreen

// compose main menu options text
menu_text = "";

for (var i = 0; i < array_length(menu_options); ++i) {
	var current_menu_option = menu_options[i];
	
	menu_text += current_menu_option + menu_options_break;
}

// position MX right next and slightly underneath to the title logo
name_x = bbox_right + 8 + 16; //300
name_y = bbox_bottom + 8 - (sprite_height / 2); //90

// position version in the bottom-left corner of the screen
version_number_x = 8; // padding left
version_number_y = room_height - 8 - 16; // padding bottom + take bottom sprockets into account

// we only want to animate up to the last frame of the title logo to only show "Castlevania"
title_last_frame = 4;

// prepare
mx_gfx_colours_fill();

// play the title music
mx_audio_play_bgm(bgmCastlevania);

// create fade-in
instance_create_depth(x, y, 0, objFadeIn);

// but pause the title logo because we only want it to animate after the fade-in has finished
image_speed = 0;