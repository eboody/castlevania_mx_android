// throw away the current subweapon (if any)
if (scope.mx_state_subweapon) {
	// if it's the same subweapon, for instance
	// when randomly dropped by an enemy or manually
	// placed in a map (like stage 18) award 5 hearts
	if (scope.mx_state_subweapon == object_index) {
		// this is copied from objItemHeart5
		scope.mx_state_hearts += 5;

		if (scope.mx_game_hearts_max < scope.mx_state_hearts) {
			scope.mx_state_hearts = scope.mx_game_hearts_max;
		}

		mx_audio_play_sfx(sndPickupHeart);
	
		// so we don't need to process this anymore
		instance_destroy();
		
		return;
	}
	
	with (instance_create_depth(other.x, other.y, other.depth, objItemSubThrown)) {
		thrown_object_index = scope.mx_state_subweapon;
	}
}

// pick up the new subweapon
scope.mx_state_subweapon = object_index;

mx_audio_play_sfx(sndPickupUpgrade);

// remove any gameplay effects that may be active
// from the current subweapon (if any)
with (objAttackStopWatch) {
	instance_destroy();
}
	
with (objDefenceAxe) {
	instance_destroy();
}
	
with (objDefenceHolyWater) {
	instance_destroy();
}

instance_destroy();