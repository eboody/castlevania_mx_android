// BEFORE calling event_inherited(), define AI behaviour in sequence (must have at least 2)
// leave this undefined for enemies which have NO behaviour, e.g.: obstacles
// and for enemies that only have ONE behaviour, e.g.: fly through bats
//ai_nodes = [ MX_AI.IDLE, MX_AI.ATTACK, ];
// you can also define ai_restart_to = 1 (or any other valid position), defaults to 0.
//ai_restart_to = 1;
ai_nodes = [
	MX_AI.IDLE,
	MX_AI.MOVE,
	MX_AI.JUMP,
	MX_AI.MOVE,
	MX_AI.JUMP,
	MX_AI.MOVE,
];

event_inherited();

hp = 3;
spawn_gibs_height = 0;

mx_col_init();

// light as a feather
yspeed_accel = 0.1;
fallspeed = 4;
jumped = false;
eyesight = 240;
idle_duration = mx_time_seconds(0.5);
move_speed = 2;
move_duration = mx_time_seconds(2);