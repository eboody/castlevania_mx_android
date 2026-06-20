// BEFORE calling event_inherited(), define AI behaviour in sequence (must have at least 2)
// leave this undefined for enemies which have NO behaviour, e.g.: obstacles
// and for enemies that only have ONE behaviour, e.g.: fly through bats
//ai_nodes = [ MX_AI.IDLE, MX_AI.ATTACK, ];
// you can also define ai_restart_to = 1 (or any other valid position), defaults to 0.
//ai_restart_to = 1;
ai_nodes = [
	MX_AI.MOVE,
	MX_AI.ATTACK,
];

event_inherited();

hp = 50;

mx_col_init();

// heavy boy
yspeed_accel = 0.3;
safe_distance = 96;
aim_height = 0;
eyesight = 128;
turn_instance = irandom(60); // make the instances act out-of-sync
dest_x = xstart;
foe_trails = false;
foe_trails_timer = 8; // frames, depends on foe's animation speed