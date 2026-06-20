if (mx_game_is_paused_or_time_stopped(false)) {
	return;
}

/// @desc move (including Simon)
// moving to the right
if (0 < moving_facing) {
	// invert motion
	if (x >= apex_right) {
		moving_facing = -moving_facing;
	} else {
		x += moving_speed;
	}
} else {
	// moving to the left
	// invert motion
	if (x <= apex_left) {
		moving_facing = -moving_facing;
	} else {
		x -= moving_speed;
	}
}

// if player is right on top, move it along
if (place_meeting(x, y - 1, parPlayer)) {
	// place_meeting is faster so let's only do this
	// if there is a general collision
	var collision_target = instance_place(x, y - 1, parPlayer);
		
	// just in case
	if (noone != collision_target) {
		// we're only on a platform if we're exactly on top of it
		// new physics always check against extra pixel row below/right so no need to add + 1 to bbox_bottom
		if (collision_target.bbox_bottom == bbox_top) {
			// before moving Simon along we must
			// check if player will be blocked
			var x_displacement = (moving_facing * moving_speed);
			
			if (
				!collision_rectangle(
					parPlayer.bbox_left + x_displacement,
					parPlayer.bbox_top,
					parPlayer.bbox_right + x_displacement,
					parPlayer.bbox_bottom,
					colSolid, false, true)
			) {
				// we can't use parPlayer.xspeed here otherwise it will:
				// lock player => parPlayer.xspeed = x_displacement;
				// accelerate player => parPlayer.xspeed += x_displacement;
				parPlayer.x += x_displacement;
			}
			
			// sink due to Simon's weight
			// and don't come back up like in Rondo unless Simon steps off
			++sink_counter;
			
			if (y < ystart + sink_distance) {
				if (0 == sink_counter % sink_frequency) {
					++y;
					parPlayer.y++;
				}
			} else {
				sink_counter = 0;
			}
		}
	}
} else {
	// if sunk, raise it back up
	if (y > ystart) {
		++sink_counter;
		
		if (0 == sink_counter % sink_frequency) {
			--y;
		}
	} else {
		sink_counter = 0;
	}
}