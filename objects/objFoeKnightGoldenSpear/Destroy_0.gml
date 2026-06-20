/// @desc explosion and glitter
if (0 >= hp) {
	instance_create_depth(x, y, depth, objFxExplosion);
	
	// generate gibs
	repeat (4) {
		instance_create_depth(x - 8, y - 8, depth, spawn_gibs);
	}
}