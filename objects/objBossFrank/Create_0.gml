scope = global; // reduce variable lookup

// BEFORE calling event_inherited(), define AI behaviour in sequence (must have at least 2)
// leave this undefined for enemies which have NO behaviour, e.g.: obstacles
// and for enemies that only have ONE behaviour, e.g.: fly through bats
//ai_nodes = [ MX_AI.IDLE, MX_AI.ATTACK, ];
// you can also define ai_restart_to = 1 (or any other valid position), defaults to 0.
//ai_restart_to = 1;
ai_nodes = [
	MX_AI.IDLE,
	MX_AI.MOVE,
	MX_AI.ATTACK,
	MX_AI.PATROL,
	MX_AI.ATTACK,
	MX_AI.PATROL,
	MX_AI.FLAME,
	MX_AI.MOVE,
	MX_AI.ATTACK,
	MX_AI.PATROL,
	MX_AI.CHARGE,
];

event_inherited();

hp = 225;

mx_col_init();

yspeed_accel = 0.1;
walkspeed = 0.5;

midway_point = room_width - 192;
flee_walkspeed = 0.75;
range_close = 96;
range_medium = 192;
charge_duration = mx_time_seconds(MX_DIFFICULTY.HARD <= scope.mx_state_difficulty ? 3 : 1.5);
flame_duration = mx_time_seconds(MX_DIFFICULTY.HARD <= scope.mx_state_difficulty ? 3 : 1.5);
flame_frequency = mx_time_seconds(MX_DIFFICULTY.HARD <= scope.mx_state_difficulty ? 0.1 : 0.5);
pound_stun_duration = mx_time_seconds(MX_DIFFICULTY.HARD <= scope.mx_state_difficulty ? 2.5 : 3.5);
pound_triggered = false;

// on NES Hard, Igor is invincible like the original, which means:
//	1) only Frank contributes to the health pool
//	2) the boss is defeated immediately after Frank dies.
//	3) Frank will reach phase 2 automatically at 50% health
igor_is_invincible = MX_DIFFICULTY.NES == scope.mx_state_difficulty;
hp_half = round(hp / 2);

// show boss bar
scope.mx_state_boss_name = "Frankenstein & Igor";

total_boss_hp = hp;

if (!igor_is_invincible) {
	with (objBossFrankIgor) {
		other.total_boss_hp += hp;
	}
}

scope.mx_state_boss_hp_max = total_boss_hp;
scope.mx_state_boss_hp = total_boss_hp;