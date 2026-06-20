// BEFORE calling event_inherited(), define AI behaviour in sequence (must have at least 2)
// leave this undefined for enemies which have NO behaviour, e.g.: obstacles
// and for enemies that only have ONE behaviour, e.g.: fly through bats
//ai_nodes = [ MX_AI.IDLE, MX_AI.ATTACK, ];
// you can also define ai_restart_to = 1 (or any other valid position), defaults to 0.
//ai_restart_to = 1;
ai_nodes = [
	MX_AI.IDLE,
	MX_AI.JUMP,
	MX_AI.IDLE,
	MX_AI.JUMP,
	MX_AI.IDLE,
	MX_AI.ATTACK,
];

event_inherited();

spawn_gibs_height = 0;
hp = 2;

mx_col_init();

yspeed_accel = 0.1;
eyesight = 240;
idle_delay = mx_time_seconds(0.5);
idle_duration = mx_time_seconds(1);
jump_xspeed = 1.5;
jump_yspeed = -2.5;
dest_x = 0;
dest_y = 0;