/// @desc only crumbles once
image_speed = 0;
image_index = 6;

// stop the earthquake
layer_enable_fx("earthquake", false);

// this will stop the shaking
collapse_stage = 3;

// trigger the smoke
with (instance_create_depth(x - 32, y, 0, objEnding1Smoke)) {
	// rising very slowly
	vspeed = -0.01;
}