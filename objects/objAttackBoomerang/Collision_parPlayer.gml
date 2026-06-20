/// @desc cull
if ((-1 == image_xscale && 0 < hspeed) || (1 == image_xscale && 0 > hspeed)) {
	instance_destroy();
}