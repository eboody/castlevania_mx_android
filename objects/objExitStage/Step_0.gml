if (mx_game_is_paused()) {
	return;
}

/// @desc trigger opening
if (sprite_index != sprAreaDoor) {
	return;
}

// we don't care if the player is not facing the door

//if (!instance_exists(player_spawned) || noone == player_spawned || door_facing != player_spawned.facing) {
if (!door_cutscene && (!instance_exists(player_spawned) || noone == player_spawned || door_facing != player_spawned.facing)) {
	////REVIEW maybe we need to cleanup this manually because
	// on player death, the instance still exists but is invalid
	//player_spawned = noone;
	
	return;
}

// start opening animation once the player touches the door (opens it)
////REVIEW this probably needs to be a rectangle collision check
if (!player_touched_door && place_meeting(x, y, player_spawned)) {
	player_touched_door = true;
	
	if (visible) {
		// start the opening animation
		image_speed = 1;
	}
	
	// for the castle entrance (stage 0) we need to make the player
	// disappear behind the pillar while also allowing them to
	// get in front of that to get the secret so we'll only show
	// the fake foreground once the player touches the door
	if (noone != door_foreground) {
		door_foreground.visible = true;
	}
}

// for the cutscene before stage 10
// trigger door once player falls through it
if (door_cutscene && parPlayer.y > bbox_top) {
	alarm[0] = 1;
			
	return;
}

// after touching the door trigger exit
if (player_touched_door && !player_cleared_door) {
	// wait until the player is on the other side of door (clears it)
	// then freeze player movement
	if (visible) {
		if (
			(1 == door_facing && player_spawned.bbox_left > bbox_right)
			|| (-1 == door_facing && player_spawned.bbox_right < bbox_left)
		) {
			// we only do this once
			player_cleared_door = true;
		
			// stop the player from controlling Simon
			player_spawned.player_in_exit_door = true;
			
			// for the normal doors hide the player to prevent the
			// distracting walking in place animation on the other
			// other side of the door's 1 pixel vertical sliver
			player_spawned.visible = false;
		
			// reset to play sound again on closing
			door_play_sound = true;
		
			// switch to closing door animation
			// unfortunately we can't simply do image_speed = -1
			// so we need to have another sprite and restart animation
			sprite_index = sprAreaDoorClose;
	
			// start closing door animation
			image_index = 0;
			image_speed = 1;

			// allow time for the door animation to play out, then exit room	
			alarm[0] = mx_time_seconds(1);
		}
	}
	
	// but for the doors in stage 0 and 16
	// we need to freeze player movement immediately
	if (!visible) {
		// we only do this once
		player_cleared_door = true;
		
		// stop the player from controlling Simon
		player_spawned.player_in_exit_door = true;
		
		// in the garden entrance (stage 0) we need to position
		// Simon exactly to the left of the foreground
		if (noone != door_foreground) {
			// these are measured according to foreground's origin
			// versus the player's origin knowing it's facing right
			//player_spawned.x = door_foreground.bbox_left - 32;
			//player_spawned.y = door_foreground.bbox_top + 48;
			player_spawned.x = bbox_left - 16 + 5; // Simon's collision mask is narrower
			player_spawned.y = bbox_top;
			
			// draw on top of player
			door_foreground.depth = player_spawned.depth - 1;
		} else {
			// for other invisible doors just make sure Simon is at
			// the correct height against the the door
			//player_spawned.y = bbox_top + 48;
			player_spawned.y = bbox_top + 32;
		}
		
		// animate Simon walking towards the door
		player_spawned.sprite_index = sprSimonWalkR;
		player_spawned.image_speed = 1;
		player_spawned.image_xscale = door_facing;
		player_spawned.hspeed = 0.5 * door_facing;
		
		// allow time for the Simon animation to play out, then exit room	
		alarm[0] = mx_time_seconds(1);
		
		// footsteps
		alarm[1] = 1;
	}
}