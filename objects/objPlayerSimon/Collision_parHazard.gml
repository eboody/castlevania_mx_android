/// @desc kill player immediately
// ignore if player is invulnerable or already taking damage
if (0 < i_frames || hurting) {
	return;
}

scope.mx_state_hp = 0;

mx_rumble(0, mx_time_seconds(1), 1);

// special dying animation
with (instance_create_depth(x, y, depth, objPlayerSimonDying)) {
	image_xscale = other.facing;
		
	// crush to last frame
	image_speed = 5;
};

instance_destroy();