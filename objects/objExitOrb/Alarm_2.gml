/// @desc count hp + hearts
mx_audio_play_sfx(sndPickupHeartSmall);

// increase hp one-by-one, but we must stop at the current max hp
++scope.mx_state_hp;

if (parPlayer.player_hp_max < scope.mx_state_hp) {
	scope.mx_state_hp = parPlayer.player_hp_max;
}

// decrease hearts one-by-one, until we reach zero
if (10 < scope.mx_state_hearts) {
	scope.mx_state_hearts = 10;
} else {
	--scope.mx_state_hearts;
}

if (0 > scope.mx_state_hearts) {
	scope.mx_state_hearts = 0;
}

// if we have toped hp AND drained all hearts we can advance to next stage (shop)
if (parPlayer.player_hp_max == scope.mx_state_hp && 0 == scope.mx_state_hearts) {
	// let's give it a bit of a breathing room
	alarm[3] = mx_time_seconds(1.5);
	
	return;
}

// otherwise, keep counting
alarm[2] = mx_time_seconds(0.25);