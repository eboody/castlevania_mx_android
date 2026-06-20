/// @desc reward health
scope.mx_state_hp += 4;

if (parPlayer.player_hp_max < scope.mx_state_hp) {
	scope.mx_state_hp = parPlayer.player_hp_max;
}

mx_audio_play_sfx(sndPickupHealth);

instance_destroy();