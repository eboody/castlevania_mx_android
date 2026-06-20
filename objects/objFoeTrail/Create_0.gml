scope = global; // reduce variable lookup

// this is just documentation
// caller must define two variables:
//foe_trails = false;
//foe_trails_timer = 8; // frames, depends on foe's animation speed
// caller must have an alarm to spawn trails:
///// @desc spawn trails
//// because this is purely visual and not gameplay
//// does not matter being an alarm which ignores pausing
//if (!foe_trails) {
//	return;
//}
//
//with (instance_create_depth(x, y, depth, objFoeTrail)) {
//	x = other.x;
//	y = other.y;
//	sprite_index = other.sprite_index;
//	image_index = other.image_index;
//	image_xscale = other.image_xscale;
//	image_yscale = other.image_yscale;
//	image_angle = other.image_angle;
//	image_alpha = other.image_alpha;
//}
//
//// repeat every x frames
//// usually until the animation ends
//alarm[0] = foe_trails_timer;

// all these must be set by the caller
x = 0;
y = 0;
sprite_index = noone;
image_index = 0;
image_xscale = 1;
image_yscale = 1;
image_angle = 0;

// will draw trails as translucent
image_alpha = 1;

// but freeze the frame
image_speed = 0;

foe_palette = palGlobal;
foe_colour = 1; // red

////REVIEW use other colours?
//foe_palette = palSimon;
//foe_colour = 0; // normal
////foe_colour = 1; // blue
////foe_colour = 2; // green

// never allow more than this on a single room
if (scope.mx_perf_max_trails_foe < instance_number(object_index)) {
	instance_destroy();
}