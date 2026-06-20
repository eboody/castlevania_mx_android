show_time = 5;
cull_timer = mx_time_seconds(show_time);
pulse_timer = mx_time_seconds(1);
bob_timer = 15; // frames
bob_direction = 1;
runtime_counter = 0;

// pause current BGM & play SFX
mx_audio_bgm_pause();
mx_audio_play_sfx(sndWeaponWatch);