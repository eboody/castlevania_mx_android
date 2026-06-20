// lock the current sprite frame
image_speed = 0;

// will hide the tile from this layer which is in this exact position
target_layer_id = undefined;

if (0 < string_length(target_layer_name)) {
	target_layer_id = layer_tilemap_get_id(layer_get_id(target_layer_name));
}

// setting noone in the editor makes GameMaker revert to object default :roll-eyes:
if (noone != spawn_object && parNULL == spawn_object) {
	spawn_object = noone;
}