scope = global; // reduce variable lookup

// copy Simon's appearance
x = parPlayer.x;
y = parPlayer.y;
sprite_index = parPlayer.sprite_index;
image_index = parPlayer.image_index;
image_xscale = parPlayer.image_xscale;
image_yscale = parPlayer.image_yscale;

// will draw trails as translucent
image_alpha = 1;

// but freeze the frame
image_speed = 0;

simon_palette = 0;

// never allow more than this on a single room
if (scope.mx_perf_max_trails_player < instance_number(object_index)) {
	instance_destroy();
}