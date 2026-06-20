/// @desc refresh boss bar (both)
event_inherited();

total_boss_hp = hp;

if (!igor_is_invincible) {
	with (objBossFrankIgor) {
		other.total_boss_hp += hp;
	}
}

scope.mx_state_boss_hp = total_boss_hp;