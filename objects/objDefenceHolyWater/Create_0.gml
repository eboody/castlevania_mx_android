// aim where the player is facing
image_xscale = parPlayer.image_xscale;

mx_audio_play_sfx(sndEnemyPound);

instance_create_depth(x, y, depth, objPopupTurnUndead);

// this is how much time undead will be turned
// also the cooldown
alarm[0] = mx_time_seconds(2);