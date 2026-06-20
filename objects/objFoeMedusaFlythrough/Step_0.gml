if (mx_game_is_paused_or_time_stopped(true, true)) {
	return;
}

if (2 <= i_frames) {
	return;
}

// move horizontally
x += topspeed * image_xscale;
	
// wave
y = ystart + (64 * cos(x / 32));
	
// remove it once it's way of view
var viewport = mx_gfx_get_viewport();
	
if (
	(x + flee_x < viewport.left)
	|| (x - flee_x > viewport.right)
) {
	instance_destroy(self, false);
}