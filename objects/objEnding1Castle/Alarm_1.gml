/// @desc explosions
// stop exploding after it has crumbled
if (3 <= collapse_stage) {
	return;
}

collapse_stage = 1;

instance_create_depth(x + irandom_range(-24, 24), y + irandom_range(-8 + image_index, 24), depth, objFxExplosion);

mx_audio_play_sfx(sndCrumble);

// repeat	
alarm[1] = explosion_period;