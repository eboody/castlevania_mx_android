/// @desc spawn item
mx_audio_play_sfx(sndEnemyHit2);

// if item is a subweapon and the same as the player's current
if (scope.mx_state_subweapon == spawn_item) {
	spawn_item = objItemHeart5;
}

instance_create_depth(x, y, depth, spawn_item);

instance_destroy();