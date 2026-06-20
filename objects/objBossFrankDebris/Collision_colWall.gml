/// @desc generate gibs
repeat (4) {
	instance_create_depth(x + irandom_range(-4, 4), y - 8, depth, objGibsDebris);
}

instance_destroy();