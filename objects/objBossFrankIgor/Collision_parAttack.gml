if (igor_is_invincible) {
	stun_timer = stun_duration;
	
	return;
}

/// @desc refresh boss bar (both)
event_inherited();

total_boss_hp = hp;

with (objBossFrank) {
	other.total_boss_hp += hp;
}

scope.mx_state_boss_hp = total_boss_hp;