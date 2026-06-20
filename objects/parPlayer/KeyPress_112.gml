/// @desc CHEAT award gold
if (!scope.mx_debug_cheats_enable) {
	return;
}

gold_awarded = 1000;
	
scope.mx_state_gold += gold_awarded;

mx_audio_play_sfx(sndPickupMoney);

// show cheat activation message
with (instance_create_depth(x, y, 0, objPopupText)) {
	text_value = "CHEAT: " + string(other.gold_awarded);
}