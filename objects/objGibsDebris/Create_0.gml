scope = global; // reduce variable lookup

// spread out
hspeed = random_range(-2, 4);
vspeed = random_range(-2, 2);

fall_speed = 0.2;
impacted_surface = false;

// never allow more than this on a single room
if (scope.mx_perf_max_debris < instance_number(object_index)) {
	instance_destroy();
}