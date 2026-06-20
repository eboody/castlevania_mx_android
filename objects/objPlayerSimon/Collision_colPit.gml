/// @desc kill player immediately
// even invulnerable, bottomless pits shouldn't care for iframes
scope.mx_state_hp = 0;

mx_rumble(0, mx_time_seconds(1), 0.5);
	
// special dying animation
with (instance_create_depth(x, y, depth, objPlayerSimonDying)) {
	image_xscale = other.facing;
	
	// make dying Simon fall even faster
	vspeed = 3;
};
	
instance_destroy();