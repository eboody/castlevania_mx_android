// BEFORE calling event_inherited(), define AI behaviour in sequence (must have at least 2)
// leave this undefined for enemies which have NO behaviour, e.g.: obstacles
// and for enemies that only have ONE behaviour, e.g.: fly through bats
//ai_nodes = [ MX_AI.IDLE, MX_AI.ATTACK, ];
// you can also define ai_restart_to = 1 (or any other valid position), defaults to 0.
//ai_restart_to = 1;
ai_nodes = [
	MX_AI.MOVE,
	MX_AI.ATTACK,
	MX_AI.MOVE,
	MX_AI.JUMP,
	MX_AI.CHARGE,
	MX_AI.MOVE,
	MX_AI.POUND,
	MX_AI.JUMP,
	MX_AI.FLAME,
	MX_AI.MOVE,
	MX_AI.JUMP,
	MX_AI.POUND,
	MX_AI.ATTACK,
	MX_AI.FLAME,
	MX_AI.MOVE,
	MX_AI.JUMP,
	MX_AI.JUMP,
];

event_inherited();

hp = 125;

// more aggressive once it's at half health
hp_phase1 = hp * 0.5;

mx_col_init();

// spawns jumping upwards
yspeed = -3;
yspeed_accel = 0.1;
walkspeed = 1;

walkspeed_phase2 = 1.5;
dest_x = 0;
slither_duration = mx_time_seconds(1);
slither_turn_frequency = round(mx_time_seconds(0.25));
slither_speed = 0.1;
jump_duration = round(mx_time_seconds(0.5));
jump_xspeed = 3;
jump_yspeed_max = 6;
jump_yspeed_phase2_extra = 4; // will add to the regular jump
jump_land_duration = round(mx_time_seconds(0.5));
swipe_duration = mx_time_seconds(1);
swipe_xspeed = 3;
swipe_windup = round(mx_time_seconds(0.667));
command_xspeed = 0.5;
command_duration = mx_time_seconds(2);
command_duration_phase2 = mx_time_seconds(3);
command_spawn_frequency = round(mx_time_seconds(0.333));
rocks_duration = mx_time_seconds(0.75);
rocks_duration_phase2 = mx_time_seconds(2.5);
rocks_spawn_frequency = round(mx_time_seconds(0.167));
gaze_duration = mx_time_seconds(2.75);

// show boss bar
scope.mx_state_boss_name = "Queen Medusa";
scope.mx_state_boss_hp_max = hp;
scope.mx_state_boss_hp = hp;