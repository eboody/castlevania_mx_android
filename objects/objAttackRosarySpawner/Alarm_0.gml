/// @desc spawn a pair of rosaries
instance_create_depth(x, y, depth, objAttackRosary);

// alternate sides and heights
with (instance_create_depth(x, y, depth, objAttackRosary)) {
	spawn_side = -1;
	spawn_offset = 32;
	image_xscale = -1;
	image_index = 1;
}

// spawn another pair
alarm[0] = 20;