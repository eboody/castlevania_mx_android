/// @desc cull (bottom)
// but only when falling past the bottom of the screen
var viewport = mx_gfx_get_viewport();
	
if (y > viewport.bottom) {
	// don't trigger the creation of shockwave
	instance_destroy(self, false);
}