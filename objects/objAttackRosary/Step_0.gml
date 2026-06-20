if (mx_game_is_paused()) {
	return;
}

if (mx_game_is_exit_orb_freeze()) {
	return;
}

/// @desc fake 3D rotation
var viewport = mx_gfx_get_viewport();

// this must be done here because it's set externally
if (0 < spawn_offset) {
	y += spawn_offset;
	
	spawn_offset = 0;
}

// rise to heaven
y += -4;

// cull when it disappears off the top of the screen
if (y < (viewport.top - 64)) {
	instance_destroy();
}

// scale size up/down to help fake the 3D rotation
if (xstart < x) {
	image_xscale -= 0.1;
}

if (xstart > x) {
	image_xscale += 0.1;
}

// keep vertical scale proportional but never flipped
image_yscale = abs(image_xscale);

// fade to fake 3D depth
image_alpha = (image_yscale / 2) - 0.25;
image_alpha = clamp(image_alpha, 0.35, 0.65);

// arc equation (radius / time)
x = xstart + (128 * cos(y / 32)) * spawn_side;

return;



////REVIEW replace the above with something
//// that allows "turning" when approaching the sides
//
//
//// arc equation (radius / time)
//x = xstart + (128 * cos(y / 32)) * spawn_side;
//
//// fake 3D rotation by "squishing" it horizontally
//// there's 3 steps:
////	near xstart the cross is always facing towards the camera so no "turning"
////	half-way between xtart and max radius, perform a "45deg half-turn"
////	near the apex perform a "full 90deg turn"
//var distance_to_apex = abs(x - xstart);
//
//
//
//// scale size up/down to help fake the 3D rotation
//// this uses cos to be orthogonal to the rotation
//// 0 => no reduction (closer to the camera)
//// 1 => reduce to half-size (on the other side of the player)
//var meh2 = clamp(2 * abs(cos(distance_to_apex)), 0.5, 4);
//
//var image_yscale_diff = 0 != meh2 ? image_yscale / meh2 : 1;
//image_yscale = meh2;
//
//// now keep horizontal scale proportional
//image_xscale = image_yscale_diff;
////image_xscale = clamp(image_xscale, 0.25, 4);
//
//
//
//
//if (32 < distance_to_apex) {
//	var meh = clamp(0.25 + sin(distance_to_apex), -0.25, 1);
//	
//	// we don't care about sign because the sprite is symmetrical
//	image_xscale *= meh;
//} else {
//	image_xscale = 1;
//}