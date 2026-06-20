/// @desc explosion (and more?)
if (0 >= hp) {
	instance_create_depth(x, y, depth, objFxSmoke);
	
	// small chance (0.75%) to spawn a heart
	var spawn_heart_chance = irandom(149);
	
	if (1 > spawn_heart_chance) {
		instance_create_depth(x, y - 8, depth, objItemHeart1);
	}
}