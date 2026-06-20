// 1 raises
// -1 lowers
frame_direction = 0 == frame_direction ? 1 : frame_direction;

// in case the editor variables are nonsensical
if (frame_lowest >= frame_highest) {
	frame_highest = 14;
	frame_lowest = 0;
}

frame_wait = mx_time_seconds(frame_wait_seconds); // 0.1 = 6 frames per second
crush_wait = mx_time_seconds(crush_wait_seconds);

frame_counter = 0;
crush_counter = crush_wait;
crush_active = false;

// animation will be manually controlled
image_speed = 0;

// if raising then start animation at the lowest
if (1 == frame_direction) {
	image_index = frame_lowest;
} else {
	// otherwise, start from the highest point
	image_index = frame_highest;
}