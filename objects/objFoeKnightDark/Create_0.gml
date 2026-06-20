// BEFORE calling event_inherited(), define AI behaviour in sequence (must have at least 2)
// leave this undefined for enemies which have NO behaviour, e.g.: obstacles
// and for enemies that only have ONE behaviour, e.g.: fly through bats
//ai_nodes = [ MX_AI.IDLE, MX_AI.ATTACK, ];
// you can also define ai_restart_to = 1 (or any other valid position), defaults to 0.
//ai_restart_to = 1;
ai_nodes = [
	MX_AI.IDLE,
	MX_AI.JUMP,
	MX_AI.CHARGE,
	MX_AI.MOVE,
];

event_inherited();

foe_goes_oob = true;
hp = 16;

mx_col_init();

yspeed_accel = 0.2;
move_accel = 0.2;
walkspeed = 1.1;
eyesight = 160;
move_duration = mx_time_seconds(2);

// spawn aiming randomly to desync multiple knights
image_xscale = 0 == irandom(1) ? -1 : 1;