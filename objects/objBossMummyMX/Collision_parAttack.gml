/// @desc refresh boss bar (both)
event_inherited();

total_boss_hp = 0;

with (objBossMummyMX) {
	other.total_boss_hp += hp;
}

scope.mx_state_boss_hp = total_boss_hp;