/// @desc explode on impact
repeat (2) {
	instance_create_depth(x + irandom_range(-4, 4), y - 4, depth, objGibsSplash);
}

instance_destroy();