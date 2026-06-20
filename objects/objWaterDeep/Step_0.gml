if (mx_game_is_paused()) {
	return;
}

/// @desc generate splashes on contact
with (parPlayer) {
	var in_contact = place_meeting(x, y, other.object_index);
		
	// enters water?
	var splash_enter = (!actor_is_in_water && in_contact);
		
	// leaves water?
	var splash_exit = (actor_is_in_water && !in_contact);
		
	// in either situation generate splashes
	if (splash_enter || splash_exit) {
		mx_audio_play_sfx(sndWaterSploosh);
			
		repeat (4) {
			instance_create_depth(x, y + (splash_exit ? 16 : -8), depth - 1, objGibsSplash);
		}
			
		actor_is_in_water = !actor_is_in_water;
	}
}

with (parFoe) {
	var in_contact = place_meeting(x, y, other.object_index);
		
	// enters water?
	var splash_enter = (!actor_is_in_water && in_contact);
		
	// leaves water?
	var splash_exit = (actor_is_in_water && !in_contact);
		
	// in either situation generate splashes
	if (splash_enter || splash_exit) {
		mx_audio_play_sfx(sndWaterSploosh);
			
		repeat (4) {
			instance_create_depth(x, y + (splash_exit ? 16 : -8), depth - 1, objGibsSplash);
		}
			
		actor_is_in_water = !actor_is_in_water;
	}
}