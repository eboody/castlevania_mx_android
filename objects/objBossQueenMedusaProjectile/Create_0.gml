// because this will only have two behaviours
// there's no need for AI think nodes

event_inherited();

mx_col_init();

yspeed_accel = 0.2;
is_falling = false;
falling_timer = 0;

mx_audio_play_sfx(sndThudWet)