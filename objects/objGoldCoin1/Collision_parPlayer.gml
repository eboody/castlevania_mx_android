/// @desc award gold
scope.mx_state_gold += gold_awarded;

mx_audio_play_sfx(sndPickupMoney);

// show pickup message
with (instance_create_depth(x, y, 0, objPopupGold)) {
	gold_value = other.gold_awarded;
}

instance_destroy();