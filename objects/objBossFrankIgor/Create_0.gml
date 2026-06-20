// BEFORE calling event_inherited(), define AI behaviour in sequence (must have at least 2)
// leave this undefined for enemies which have NO behaviour, e.g.: obstacles
// and for enemies that only have ONE behaviour, e.g.: fly through bats
//ai_nodes = [ MX_AI.IDLE, MX_AI.ATTACK, ];
// you can also define ai_restart_to = 1 (or any other valid position), defaults to 0.
//ai_restart_to = 1;
ai_nodes = [
	MX_AI.IDLE,
	MX_AI.JUMP,
	MX_AI.JUMP,
	MX_AI.JUMP,
	MX_AI.JUMP,
	MX_AI.JUMP,
];

event_inherited();

hp = 75;

mx_col_init();

// light as a feather
yspeed_accel = 0.1;
eyesight = 384;
first_jump = true;
idle_duration = mx_time_seconds(0.5);
stun_timer = 0;
stun_duration = mx_time_seconds(1);

// on NES Hard, Igor is invincible like the original, which means:
//	1) only Frank contributes to the health pool
//	2) the boss is defeated immediately after Frank dies.
igor_is_invincible = MX_DIFFICULTY.NES == scope.mx_state_difficulty;

if (igor_is_invincible) {
	hp = 9999;
	
	// so we do not want to execute the combined health calculation
	return;
}

// show boss bar
scope.mx_state_boss_name = "Frankenstein & Igor";

total_boss_hp = hp;

with (objBossFrank) {
	other.total_boss_hp += hp;
}

scope.mx_state_boss_hp_max = total_boss_hp;
scope.mx_state_boss_hp = total_boss_hp;