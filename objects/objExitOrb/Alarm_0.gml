/// @desc wake
// stop for dramatic effect
audio_stop_all();

// play the heartbeat sound
mx_audio_play_fanfare(sndPickupOrb);

// orb falls down after the fanfare stops playing
alarm[1] = mx_time_seconds(4);

// just in case, destroy any foes that might persist
// like the Gorgon's snakes or any other projectile
instance_destroy(parFoe);

visible = true;