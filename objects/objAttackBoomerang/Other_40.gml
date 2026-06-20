/// @desc cull (when returning)
if ((-1 == image_xscale && x > xstart) || (1 == image_xscale && x < xstart)) {
	instance_destroy();
}