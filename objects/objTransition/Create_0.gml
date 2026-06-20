scope = global; // reduce variable lookup

string_text_contents = @"Data Saved";

status_slot = mx_savefile_get_slot_from_state();

// where to go from this transition depending on the next stage (advanced by the shop)
goto_room = mx_game_transition_room_goto(status_slot.stage);

// show last save icon on the map
var assets_layer = layer_get_id("Assets");
map_current_save = layer_sprite_get_id(assets_layer, "map_current_save");
map_current_boss = layer_sprite_get_id(assets_layer, "map_current_boss");

// determine where to put it depending on the next stage (advanced by the shop)
var map_current_save_position = mx_game_status_map_position(status_slot.stage);
var map_current_boss_position = mx_game_status_map_boss(status_slot.stage);

// place on the proper map location
layer_sprite_x(map_current_save, map_current_save_position.x);
layer_sprite_y(map_current_save, map_current_save_position.y);
layer_sprite_x(map_current_boss, map_current_boss_position.x);
layer_sprite_y(map_current_boss, map_current_boss_position.y);

// allow transition to be auto-skipped
if (scope.mx_settings_tweak_skip_shop_dialogue) {
	alarm[0] = 1;
} else {
	alarm[0] = mx_time_seconds(7.3); // timed to Simon walking offscreen
}

// create fade-in
instance_create_depth(x, y, 0, objFadeIn);

// play the amazing 8-bit rendition by Leoder of the Super Castlevania IV map transition
// while this is too long, it cuts off perfectly when Simon walks offscreen
mx_audio_play_fanfare(fanTransition);