/// @desc walk to middle of screen
if (x <= room_middle_x) {
	// we only do this once
	if (sprite_index == sprIntroSimonPose) {
		return;
	}
	
	// stop moving
	hspeed = 0;
	
	// reset animation
	image_index = 0;
	
	// change to pose
	sprite_index = sprIntroSimonPose;
}

// fetch user input
mx_input_read();

// allow user to skip and go directly to next
if (kAccept || kPause) {
	alarm[0] = 1;
}