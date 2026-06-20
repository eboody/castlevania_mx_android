/// @desc grant invulnerability
mx_rumble(0, mx_time_seconds(0.5), 0.5);
mx_audio_play_sfx(sndRosary);

// make player invulnerable to damage for 5 seconds
other.i_frames = mx_time_seconds(5);

instance_destroy();