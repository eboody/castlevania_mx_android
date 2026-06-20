/// @desc pull curtain
// create a slow fade-out
with (instance_create_depth(x, y, 0, objFadeOut)) {
	image_speed = 0.25;
}

alarm[0] = mx_time_seconds(2);