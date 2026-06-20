/// @desc reward hearts
scope.mx_state_hearts += 5;

if (scope.mx_game_hearts_max < scope.mx_state_hearts) {
	scope.mx_state_hearts = scope.mx_game_hearts_max;
}

mx_audio_play_sfx(sndPickupHeart);

instance_destroy();