/// @desc never splatt vertical
event_inherited();

// make it disappear instead
if (impacted_surface && 1 > image_xscale) {
	image_alpha = 0;
}