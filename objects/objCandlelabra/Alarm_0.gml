/// @desc stop absorbing editor placed item
spawn_item_absorbed = true;

// visually turn this into a blue candlelabra for sub-weapons
if (object_get_parent(spawn_item) == parItemSub) {
	sprite_index = sprCandleSub;
}