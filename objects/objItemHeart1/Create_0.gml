event_inherited();

// fall slowly
fallspeed = 0.5;

// make it face same as player facing to make
// it more enjoyable to jump and attack candleabras
// we don't use image_xscale otherwise the sprite will flip
dir = parPlayer.facing;

if (0 == dir) {
	// just in case
	dir = 0 == irandom(1) ? -1 : 1;
}

// never allow more than this on a single room
if (scope.mx_perf_max_hearts < instance_number(object_index)) {
	instance_destroy();
}