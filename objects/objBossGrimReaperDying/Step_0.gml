/// @desc fade & spin
if (0 == ++fade_timer % fade_frequency) {
	image_alpha -= 0.1;
}

image_angle += 5;