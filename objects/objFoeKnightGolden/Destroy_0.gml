/// @desc MOAR treasure
event_inherited();

if (0 >= hp) {
	instance_create_depth(x + 8, y - 8, depth, objGoldCoin5);
	instance_create_depth(x - 8, y - 8, depth, objGoldCoin5);
	instance_create_depth(x, y, depth, objGoldBag1000);
	
	// generate gibs
	repeat (4) {
		instance_create_depth(x - 8, y - 16, depth, spawn_gibs);
	}
}