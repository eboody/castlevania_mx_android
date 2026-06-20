/// @desc kill all enemies on screen
instance_create_depth(x, y, depth, objAttackRosarySpawner);

// get current screen bounds
var viewport = mx_gfx_get_viewport();

with (parFoe) {
	if (point_in_rectangle(x, y, viewport.left, viewport.top, viewport.right, viewport.bottom)) {
		// make sure their despawn effects play out
		hp = 0;
		
		// and tack on more mayhem
		instance_create_depth(x, y, depth, objGibsHolyFire);
		
		instance_destroy();
	}
}

instance_destroy();