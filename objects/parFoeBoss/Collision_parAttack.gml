/// @desc refresh boss bar
event_inherited();

scope.mx_state_boss_hp = hp;

if (0 >= hp) {
	mx_audio_play_sfx(sndBossHit0);
}