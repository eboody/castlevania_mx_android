// check for collision inside/outside the bounding box
// to make sure we get precise camera lock position
margin_h = -5; // used to be 5
margin_v = 8;

// if the player spawns inside the camera lock
// regardless of where the player is on screen
if (collision_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom, objSpawnPlayer, false, true)) {
	if (lock_horizontal) {
		// lock camera movement on the horizontal axis
		camera_set_view_speed(view_camera, 0, -1);
	
		// we only do this once
		camera_set_view_pos(view_camera, spawn_camera_lock_coord, objSpawnPlayer.y);
	} else {
		// lock camera movement on the vertical axis
		camera_set_view_speed(view_camera, -1, 0);
	
		// we only do this once
		camera_set_view_pos(view_camera, objSpawnPlayer.x, spawn_camera_lock_coord);
	}
}