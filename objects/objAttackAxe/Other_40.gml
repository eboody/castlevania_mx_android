/// @desc cull (bottom)
// but only when falling past the bottom of the screen
if (4 < vspeed) {
	var viewport = mx_gfx_get_viewport();
	
	if (y > viewport.bottom) {
		instance_destroy();
	}
}