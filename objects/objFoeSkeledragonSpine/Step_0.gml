if (mx_game_is_paused_or_time_stopped(true, true)) {
	return;
}

if (2 <= i_frames) {
	return;
}

/// @desc orderly death of spine parts
if (trigger_death) {
	--trigger_countdown;
	
	if (0 >= trigger_countdown) {
		hp = 0;
		
		instance_destroy();
	}
	
	return;
}

// monitor parent head to match any vertical movement
// for the default 6 spine parts:
//	part #5 will be closest to the wall
//	part #0 will be closest to the head
if (instance_exists(objFoeSkeledragon)) {
	with (objFoeSkeledragon) {
		// we are looking for our parent head
		if (id == other.parent_head_id) {
			// spine parts closer to the head move more
			var displace_part = 1 - ((1 + other.spine_position) / spine_parts_max);
			
			// the spine part attached to the wall never moves
			if (0 != displace_part) {
				var displace_distance = (y - ystart) * displace_part;
		
				// ignore very small displacement values
				if (0.1 < abs(displace_distance)) {
					other.y = other.ystart + displace_distance;
				}
			}
		}
	}
}