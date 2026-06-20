if (0 == moving_facing) {
	moving_facing = 1;
}

apex_right = xstart + amplitude;
apex_left = xstart - amplitude;

// make platforms sink a few pixels when Simon is on top
sink_counter = 0;
sink_frequency = 2; // in frames
sink_distance = 3; // in pixels