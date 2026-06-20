/// @desc spawn trails
with (instance_create_depth(x, y, depth, objPlayerSimonTrail)) {
	simon_palette = other.simon_palette;
}

// repeat every fourth frame
alarm[0] = 4;