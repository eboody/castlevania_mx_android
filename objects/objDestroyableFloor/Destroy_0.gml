/// @desc remove tile, gen debris, sfx, etc.
mx_audio_play_sfx(sndBlockBreak);

// remove tile
if (target_layer_id) {
	tilemap_set_at_pixel(target_layer_id, 0, x, y);
}

// generate debris
repeat (4) {
	instance_create_depth(x + 8, y + 8, depth, objGibsDebris);
}

// spawn a pork chop (or whatever was defined)
if (noone != spawn_object) {
	instance_create_depth(x + 8, y + 8, depth, spawn_object);
}