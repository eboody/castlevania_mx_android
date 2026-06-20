/// @desc explosion, gold coin and gib
if (0 >= hp) {
	mx_audio_play_sfx(sndEnemyHit0);
	
	// we need to be tame with effects, treasure and gibs
	// because this will be spawned for every spine part
	instance_create_depth(x, y, depth, objFxExplosionSmall);
	instance_create_depth(x, y, depth, objGoldCoin1);
	instance_create_depth(x + irandom_range(-4, 4), y + spawn_gibs_height, depth, spawn_gibs);
}