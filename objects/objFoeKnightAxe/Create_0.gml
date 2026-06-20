// BEFORE calling event_inherited(), define AI behaviour in sequence (must have at least 2)
// leave this undefined for enemies which have NO behaviour, e.g.: obstacles
// and for enemies that only have ONE behaviour, e.g.: fly through bats
//ai_nodes = [ MX_AI.IDLE, MX_AI.ATTACK, ];
// you can also define ai_restart_to = 1 (or any other valid position), defaults to 0.
ai_restart_to = 1;
ai_nodes = [
	MX_AI.IDLE,
	MX_AI.MOVE,
	MX_AI.ATTACK,
];

event_inherited();

spawn_gibs = objGibsArmour;
spawn_gibs_height = 0;
hp = 60;

mx_col_init();

// heavy boy
yspeed_accel = 0.3;
arc_distance = 24;
safe_distance = 96;
close_distance = 192;
aim_height = 0;
// heights chosen to force Simon to crouch
throw_height_high = -14; // to prevent damage from a high throw 
throw_height_low = 9; // to hit a low throw
throw_height_arc = -8;
throw_delay = round(mx_time_seconds(0.35));
turn_instance = irandom(60); // make the instances act out-of-sync
dest_x = xstart;