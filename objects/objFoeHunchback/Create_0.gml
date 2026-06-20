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

hp = 3;

mx_col_init();

// light as a feather
yspeed_accel = 0.1;
eyesight = 184;
first_jump = true;
idle_duration = mx_time_seconds(0.5);