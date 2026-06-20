// lock the current sprite frame
image_speed = 0;

// will hide the tile from this layer which is in this exact position
target_layer_id = undefined;

if (0 < string_length(target_layer_name)) {
	target_layer_id = layer_tilemap_get_id(layer_get_id(target_layer_name));
}

// fall direction determines rotation into right (1) or left (-1)
// a fall direction of 0 means straight down without rotation

// fall speed should be
// 0.2 => gravity
// 0.05 => slower
// 0.01 => dramatic slow

// collapse will be triggered by player standing on it
player_touched = false;
collapse_start_counter = 0;
collapse_real_counter = 0;
rotation_angle = 0; // 0 => RIGHT