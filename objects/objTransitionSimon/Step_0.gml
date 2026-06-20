if (x > stop_moving_at_x) {
	// we only do this once
	if (sprite_index == sprIntroSimonPose) {
		return;
	}
	
	// stop moving
	hspeed = 0;
	
	// reset animation
	image_index = 0;
	
	// freeze frame
	image_speed = 0;
	
	// change to pose
	sprite_index = sprIntroSimonPose;
}