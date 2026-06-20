/// @desc petrify
player_stun_time = mx_time_seconds(2);

player_petrified = true;
xspeed = 0;

if (!audio_is_playing(sndMenuReject)) {
	mx_audio_play_sfx(sndMenuReject);
}