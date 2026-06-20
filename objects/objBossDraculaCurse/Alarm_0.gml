/// @desc spawn trails
// because this is purely visual and not gameplay
// does not matter being an alarm which ignores pausing
if (!foe_trails) {
	return;
}

with (instance_create_depth(x, y, depth, objFoeTrail)) {
	x = other.x;
	y = other.y;
	sprite_index = other.sprite_index;
	image_index = other.image_index;
	image_xscale = other.image_xscale;
	image_yscale = other.image_yscale;
	image_angle = other.image_angle;
	image_alpha = other.image_alpha;
}

// repeat every x frames
// usually until the animation ends
alarm[0] = foe_trails_timer;