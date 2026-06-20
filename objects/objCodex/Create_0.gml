scope = global; // reduce variable lookup

// by default select the first menu option
// menu options go from 0 to menu_options_max defined below
menu_selection = 0;

// the codex menu is on the left-hand side of the screen
menu_options_spacer = 16;
menu_options_y = y + menu_options_spacer;
menu_options_x = x + 8 + 16; // padding left + space for selector icon;
menu_options = mx_game_codex_map(noone, scope.mx_state_bestiary);
////DEBUG test show entire bestiary
//menu_options = mx_game_codex_map(noone, [0,2,4,6,8,10,12,14,16,18,20,22,24,26,28,30,32,34,36,38,40,42,44,46,48,50,52,54,56,58]);
menu_options_max = array_length(menu_options) - 1; // menu options go from 0 to this number

// will start scrolling down once menu_selection reaches this number
menu_options_scroll_start = 3;

// be sure creating a save always puts the first element in (Simon)
menu_options_start = menu_options[0];

// show an icon next to each option
// sprite is 16x16 but is not perfectly centred
menu_options_icon = sprItemHeart;
menu_options_icon_x = menu_options_x + 13;
menu_options_icon_y = -500; // start offscreen

// each entry only has 2 frames of animation
codex_sprite_ticks = 0;
codex_sprite_index_start = menu_options_start.frame;
codex_sprite_index = codex_sprite_index_start;
codex_sprite_x = 230;
codex_sprite_y = 16;

codex_desc_x = 12;
codex_desc_y = 116;
codex_desc_text = menu_options_start.desc;

// prepare
mx_gfx_colours_fill();

// create fade-in
instance_create_depth(x, y, 0, objFadeIn);