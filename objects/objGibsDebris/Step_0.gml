if (mx_game_is_paused()) {
	return;
}

/// @desc fade & fall
vspeed += fall_speed;

image_alpha -= 0.005;

if (0 == image_alpha) {
	instance_destroy();
}