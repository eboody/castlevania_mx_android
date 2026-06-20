if (mx_game_is_paused_or_time_stopped(true)) {
	return;
}

/// @desc viewable, stunned, caged
// for many enemies, AI requires checking if it's within the viewport
var current_viewport = mx_gfx_get_viewport();

foe_is_in_view = x > current_viewport.left - 16 && x < current_viewport.right + 16 && y > current_viewport.top - 8 && y < current_viewport.bottom + 8;

// wakey, wakey! Eggs and bakey!
// used for enemies that do not have eye-sight
if (sleeping && foe_is_in_view) {
	sleeping = false;
}

// when hit, calc invulnerability frames
if (0 < i_frames) {
	--i_frames;
	
	// "stunlock" the current animation frame
	image_speed = 0;
}

// by default foes can't go out-of-bounds
// some foes can, e.g.: medusa-heads, etc.
if (!foe_goes_oob) {
	if (0 > x) {
		x = 0;
	} else {
		if (room_width < x) {
			x = room_width;
		}
	}
}