/// @desc cull (bottom)
// but only when falling past the bottom of the screen
if (0 < yspeed) {
	var viewport = mx_gfx_get_viewport();
	
	if (y > viewport.bottom + 16) {
		instance_destroy();
	}
}