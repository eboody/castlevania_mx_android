/// @desc absorb editor placed item
if (!spawn_item_absorbed) {
	spawn_item_absorbed = true;
	spawn_item = other.object_index;

	instance_destroy(other);
	
	// change sprite if item is a sub-weapon
	alarm[0] = 1;
}