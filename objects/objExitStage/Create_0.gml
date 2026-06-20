scope = global; // reduce variable lookup

// this will hold the player after they spawn
player_spawned = noone;

player_touched_door = false;
player_cleared_door = false;

// the sound will only play twice: end of opening / closing
door_play_sound = door_visible;

// if unset, assume it's exiting to the right
// 1 = EXIT RIGHT
// -1 = EXIT LEFT
if (0 == door_facing) {
	door_facing = 1;
}

// show door sprite and play sounds
visible = door_visible;

// not animated at the start
image_speed = 0;

// invert sprite if it's on the left-hand side of the screen
image_xscale = door_facing;