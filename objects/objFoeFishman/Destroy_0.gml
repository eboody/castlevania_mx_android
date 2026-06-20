/// @desc spawn another
event_inherited();

// with some delay
with (instance_create_depth(xstart, ystart, depth, objFoeFishman)) {
	i_frames = other.respawn_delay;
}