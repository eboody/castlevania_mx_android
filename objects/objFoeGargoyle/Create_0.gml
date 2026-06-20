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
	MX_AI.MOVE,
];

event_inherited();

hp = 40;

mx_col_init();

// heavy boy
yspeed_accel = 0.3;
eyesight = 240;
move_maxspeed = 2;
move_accel = 0.1;
attack_frequency = round(mx_time_seconds(0.5));
// make the instances act out-of-sync
turn_instance = irandom_range(mx_time_seconds(1), mx_time_seconds(4));
dest_x = 0;
dest_y = 0;