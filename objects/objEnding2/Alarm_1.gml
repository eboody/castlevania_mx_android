/// @desc fade out text
// we'll keep showing the last one so don't repeat
if (items_text_contents_last > item_position) {
	item_fading_in = false;
	item_fading_out = true;

	// should take around 6x5 frames to fade out
	alarm[2] = ceil(item_fade_frames * (1 / item_fade_speed));

	// repeat
	alarm[1] = item_cadence;
} else {
	// stay on the last one
	item_position = items_text_contents_last;
	
	// will slow fade & return to main menu
	alarm[3] = mx_time_seconds(4);
}