/// @desc ricochet (inert)
with (instance_create_depth(x, y, depth, objAttackDaggerRicochet)) {
	// throw in the oposite direction
	hspeed *= -other.image_xscale;
}

instance_destroy();