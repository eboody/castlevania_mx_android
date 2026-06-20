scope = global; // reduce variable lookup

menu_options_spacer = 16;
menu_options_separator = (scope.mx_ui_text_separation * 2) + menu_options_spacer;
menu_options_y = y + 8 + menu_options_spacer;
menu_options_x = x + 8 + 32; // padding left + space for selector icon

// the upgrade icons will be hidden for new game or for slots which have not purchased them
// they will be moved offscreen (up) and moved back if they should be visible
// fetch upgrade icon ids and hide all of them
upgrade_icons = mx_game_status_upgrade_icons_get_reset();

status_slot = mx_savefile_get_slot_from_state();

// status text & upgrade icons
status_text = mx_game_status_text(status_slot);
mx_game_status_upgrade_icons_toggle(status_slot, upgrade_icons);

// show last save icon on the map
var assets_layer = layer_get_id("Assets");
map_last_save = layer_sprite_get_id(assets_layer, "map_last_save");
map_next_boss = layer_sprite_get_id(assets_layer, "map_next_boss");

// determine where to put it depending on the current stage
var map_last_save_position = mx_game_status_map_position(status_slot.stage);
var map_next_boss_position = mx_game_status_map_boss(status_slot.stage);

// place on the proper map location
layer_sprite_x(map_last_save, map_last_save_position.x);
layer_sprite_y(map_last_save, map_last_save_position.y);
layer_sprite_x(map_next_boss, map_next_boss_position.x);
layer_sprite_y(map_next_boss, map_next_boss_position.y);

// prepare
mx_gfx_colours_fill();

// create fade-in
instance_create_depth(x, y, 0, objFadeIn);