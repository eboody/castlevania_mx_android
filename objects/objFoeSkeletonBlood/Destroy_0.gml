/// @desc melt down
if (0 >= hp) {
	mx_audio_play_sfx(sndDrip);

	// one-hit and it will collapse
	// but can never be destroyed permanently
	// collapse to a puddle (will not harm Simon)
	with (instance_create_depth(x, y, depth, objFoeSkeletonBloodMelted)) {
		image_xscale = other.image_xscale;
	}
}